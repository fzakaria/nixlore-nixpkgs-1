From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Sun, 31 Dec 2023 16:28:48 +0000
Message-ID: <277633.rc1438906204@nixpkgs.nixlore.dev>
In-Reply-To: <277633.rc1438905807@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.rc1438905807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1438906204
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -110,6 +112,38 @@ in
>        example = "installer";
>      };
>  
> +    image = {
> +
> +      id = lib.mkOption {

Anyhow we can change this later we dont have to block this from being merged on it. Just curious if we can make this nicer out of the box.
