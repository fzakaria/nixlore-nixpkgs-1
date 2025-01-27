From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_24: 2.24.11 -> 2.24.12
Date: Mon, 27 Jan 2025 20:05:55 +0000
Message-ID: <375820.c2616781072@nixpkgs.nixlore.dev>
In-Reply-To: <375820@nixpkgs.nixlore.dev>
References: <375820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375820#issuecomment-2616781072
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package often breaks because something else in nixpkgs breaks dependencies of `nixStatic`. It's quite often broken actually for this reason, so I have reasons to believe not many people actually want to use it.

In a twist of fate, _I_ need it for [work](https://qumulo.com) reasons, so the bisection is doing double duty. You're right that it's broken by a dependency, and an odd one at that. [I bisected](https://github.com/NixOS/nixpkgs/pull/353968#issuecomment-2616767052) it to c55530f978aaa224bc6d64f2f134f7fdbbedc42e, committed as https://github.com/NixOS/nixpkgs/pull/353968. It doesn't block this PR in any case.
