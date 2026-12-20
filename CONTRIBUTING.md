# Building Mail::ListDetector from Git

Install Dist::Zilla and cpanminus, then run these commands from the
[repository](https://github.com/mstevens/Mail--ListDetector) root.

```sh
dzil authordeps --missing | cpanm
dzil listdeps --author --missing | cpanm
dzil test
dzil build
```

`dzil test` enables author testing against the built distribution.
The Test::Kwalitee checks run when either `AUTHOR_TESTING` or
`RELEASE_TESTING` is enabled.

## Editing the documentation

Edit the POD in `lib/Mail/ListDetector.pm` and run `dzil build`.
PodWeaver uses `weaver.ini` to append a copyright and license section
to each module. ReadmeAnyFromPod then renders the main module's POD
as `README.md` for GitHub and plain text `README` for CPAN.
Review and commit the regenerated `README.md` with the POD changes.
Keep author credits in the source POD and `AUTHORS`.

## Packaging

The version comes from `lib/Mail/ListDetector.pm`. Edit `dist.ini` for
prerequisites and package metadata. The build generates `Makefile.PL`,
`META.json`, `META.yml` and `MANIFEST` in the distribution directory.
The License plugin replaces the short source notice with the full
Perl 5 terms in the archive. To check the consumer installation,
unpack `Mail-ListDetector-VERSION.tar.gz` in a clean directory and
follow the installation instructions in its `README`.
