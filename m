From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.2.2 -> 5.3.1
Date: Tue, 24 Sep 2024 14:44:21 +0000
Message-ID: <344008.c2371518610@nixpkgs.nixlore.dev>
In-Reply-To: <344008@nixpkgs.nixlore.dev>
References: <344008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344008#issuecomment-2371518610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highlights from the release notes (cc @emilazy):

* The never-documented `--nostalgia` option has been removed. It was causing bug reports.
* Support for [OSF/1](https://en.wikipedia.org/wiki/OSF/1) has been removed.

I'm going to do a set of builds in the stdenv, then assuming that goes well, I'm inclined to merge.
