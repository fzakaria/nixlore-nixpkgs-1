From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Fri, 15 Mar 2024 19:21:59 +0000
Message-ID: <294725.c2000312026@nixpkgs.nixlore.dev>
In-Reply-To: <294725@nixpkgs.nixlore.dev>
References: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-2000312026
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm thinking about adding a `config.disableDarwinNixOSTests` to nixpkgs to make <https://github.com/NixOS/nixpkgs/blob/795c30faca6c5c7f1296696ad8fce17e2865bafd/nixos/lib/testing/nodes.nix#L19-L34> throw for any attempt to build NixOS tests on Darwin, to give CI an escape hatch to return the old behavior

Does anyone have opinions on this?

I'll probably have a PR prepared today or tomorrow
