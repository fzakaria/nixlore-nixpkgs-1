From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Crystal programming language
Date: Wed, 02 Apr 2025 16:14:26 +0000
Message-ID: <380143.c2773089697@nixpkgs.nixlore.dev>
In-Reply-To: <380143@nixpkgs.nixlore.dev>
References: <380143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380143#issuecomment-2773089697
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Crystal 1.16 being released soon we may be able to drop Crystal 1.11 in nixpkgs before the 25.05 breaking changes deadline (https://github.com/NixOS/nixpkgs/issues/393359). This would make it possible to simplify the derivation more and make maintenance easier for next cycle.

Ideally the @NixOS/crystal-lang team is also added to [`team-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix) to receive pings with the other language teams.
