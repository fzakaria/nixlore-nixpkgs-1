From: "SirBerg" <SirBerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volanta: init at 1.10.10
Date: Wed, 26 Feb 2025 09:28:50 +0000
Message-ID: <385206.rc1971239856@nixpkgs.nixlore.dev>
In-Reply-To: <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
References: <385206@nixpkgs.nixlore.dev> <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385206#discussion_r1971239856
X-GitHub-Login: SirBerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
> @@ -0,0 +1,31 @@
> +{ appimageTools, fetchurl, lib }:
> +let
> +  pname = "volanta";
> +  version = "1.10.10";
> +  src = builtins.fetchurl {

That was fast :+1:, thanks. Is the newer version OK for you (only fetchurl instead of builtins.fetchurl)?
