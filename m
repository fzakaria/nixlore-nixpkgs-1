From: "tomaskallup" <tomaskallup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.typescript-language-server
Date: Wed, 15 May 2024 08:09:34 +0000
Message-ID: <311638.c2111851568@nixpkgs.nixlore.dev>
In-Reply-To: <311638@nixpkgs.nixlore.dev>
References: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638#issuecomment-2111851568
X-GitHub-Login: tomaskallup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I removed those packages from config, did a `sudo nixos-rebuild switch --upgrade`, then re-added them and I still cannot build. I have no idea what to do, since the build log doesn't contain any error. My Nix is still at 2.18.1 after the upgrade, which makes sense, since that is the version in 23.11.

However running the `nix build nixpkgs/e0da498ad77a#nodePackages.typescript-language-server` command you provided, that seems to build fine, but running `nix build nixpkgs/2bbfcd0deebb8b3a8d2514e87746eb055982d08c#nodePackages.typescript-language-server` fails.
