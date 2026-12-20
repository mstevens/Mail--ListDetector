#!/usr/bin/perl -w

use strict;
use Test::More;

plan skip_all => 'Distribution quality checks run under dzil test'
    unless $ENV{AUTHOR_TESTING} || $ENV{RELEASE_TESTING};

require Test::Kwalitee;
Test::Kwalitee->import();
