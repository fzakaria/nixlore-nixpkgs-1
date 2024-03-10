From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Sun, 10 Mar 2024 19:55:39 +0000
Message-ID: <294725.c1987344955@nixpkgs.nixlore.dev>
In-Reply-To: <294725@nixpkgs.nixlore.dev>
References: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-1987344955
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to build Linux products on NixOS using something like `darwin.linux-builder` but we don't yet have a way to do that in the course of a Nix build.  See:

https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder
