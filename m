From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] nixos/guix: init
Date: Thu, 07 Dec 2023 11:19:55 +0000
Message-ID: <272632.c1845162356@nixpkgs.nixlore.dev>
In-Reply-To: <272632@nixpkgs.nixlore.dev>
References: <272632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272632#issuecomment-1845162356
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was about to post a review seconds before seeing it merged but whatever. Here's the result anyways to not make it a waste.

Result of `nixpkgs-review pr 272632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- guix

Both `guix.basic` and `guix.publish` have been built and passed successfully. Not much problem encountered with a basic test drive (tested with an interactive test driver on one of the tests).
