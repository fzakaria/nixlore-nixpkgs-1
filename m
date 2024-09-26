From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_18: 2.18.7 -> 2.18.8
Date: Thu, 26 Sep 2024 18:52:49 +0000
Message-ID: <344701.rc1777592574@nixpkgs.nixlore.dev>
In-Reply-To: <344701.patch.a0e4ea34d462@nixpkgs.nixlore.dev>
References: <344701@nixpkgs.nixlore.dev> <344701.patch.a0e4ea34d462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344701#discussion_r1777592574
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -175,8 +175,8 @@ in lib.makeExtensible (self: ({
>    };
>  
>    nix_2_18 = common {
> -    version = "2.18.7";
> -    hash = "sha256-ZfcL4utJHuxCGILb/zIeXVVbHkskgp70+c2IitkFJwA=";
> +    version = "2.18.8";

We also need to update fallback paths here.
