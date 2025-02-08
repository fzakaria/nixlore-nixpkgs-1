From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: fix build
Date: Sat, 08 Feb 2025 14:12:35 +0000
Message-ID: <380181.rc1947832925@nixpkgs.nixlore.dev>
In-Reply-To: <380181.patch.4e2e89e516a0@nixpkgs.nixlore.dev>
References: <380181@nixpkgs.nixlore.dev> <380181.patch.4e2e89e516a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380181#discussion_r1947832925
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
> @@ -90,7 +90,7 @@ stdenv.mkDerivation {
>      # Adjust directory structure, so that the `.desktop` etc. files are
>      # properly detected
>      mkdir bin
> -    mv app/usr/share .

Please don't, instead fix the symlinks.
