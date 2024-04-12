From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sparrow : 1.8.4 -> 1.9.0
Date: Fri, 12 Apr 2024 18:17:03 +0000
Message-ID: <303393.rc1562985732@nixpkgs.nixlore.dev>
In-Reply-To: <303393.patch.de1719e41a71@nixpkgs.nixlore.dev>
References: <303393@nixpkgs.nixlore.dev> <303393.patch.de1719e41a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303393#discussion_r1562985732
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/default.nix b/pkgs/applications/blockchains/sparrow/default.nix
> @@ -150,7 +150,6 @@ let
>        # with one from Nixpkgs.
>        gzip -c ${torWrapper}  > tor.gz
>        cp tor.gz modules/kmp.tor.binary.linuxx64/kmptor/linux/x64/tor.gz
> -      find modules

This line was left over from a troubleshooting session.
So I went ahead and removed it.
