From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Thu, 21 Nov 2024 20:23:04 +0000
Message-ID: <357774.c2492195048@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2492195048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

* https://github.com/NixOS/nixpkgs/pull/357981 is currently building the tests on the community builder for SystemTap.

* Can we bump `libmysqlclient`? It’s very early in the release cycle.

* The cdrtools author passed away; I believe https://codeberg.org/schilytools/schilytools is a maintained fork. However it has a somewhat controversial and iffy licensing situation; IIRC we have a bunch of stuff depending on it that probably ought not to. @fabianhjr do I recall correctly that you had a PR to remove at least one use of it?

* cdrkit (a fork of cdrtools before its licence changed) is dead. A lot of distributions package it, however; perhaps Debian or Fedora or Gentoo might have a patch?
