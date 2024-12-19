From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook: fix unbound variable error with `set -u`
Date: Thu, 19 Dec 2024 13:06:22 +0000
Message-ID: <366514.c2553859852@nixpkgs.nixlore.dev>
In-Reply-To: <366514@nixpkgs.nixlore.dev>
References: <366514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366514#issuecomment-2553859852
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix for both `wrapGappsHook` and `patch-shebangs.sh`.
I'm currently testing it with `./maintainers/scripts/update-dotnet-lockfiles.nix` but it's taking a while since it decided to rebuild everything from source up to gcc 😩
