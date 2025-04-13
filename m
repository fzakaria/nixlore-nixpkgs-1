From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 19:54:55 +0000
Message-ID: <395063.c2800098911@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2800098911
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > or drop farstream and dependents
> 
> I wonder how many of its dependents require it vs. having an optional dependency on it. Either way doesn't seem too widely used.

there is 
- `telepathy` (unmaintained, should be dropped)
- `pidgin`, does use it on 2.14.14 version (stable from 2 months ago), there is a beta preview of 3.x (2.91.0, few days ago) that will likely break pidgin addons
- `gajim`, has an upstream PR dropping the libnice/farstream dependencies (but the PR isn't exactly small, i don't feel confident cherrypicking that to nix)

There are no further dependents on farstream.
