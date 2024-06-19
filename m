From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vkd3d-proton: update and adopt
Date: Wed, 19 Jun 2024 04:29:27 +0000
Message-ID: <319877.rc1645382656@nixpkgs.nixlore.dev>
In-Reply-To: <319877.rc1644110054@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev> <319877.rc1644110054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877#discussion_r1645382656
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
> @@ -5,11 +5,11 @@
> [...]
>      pname = "vkd3d-proton";
> -    version = "2.11.1-unstable-2024-03-07";
> +    version = "2.12";
>      src = fetchFromGitHub {
>        owner = "HansKristian-Work";
>        repo = "vkd3d-proton";
> -      rev = "ffb04fb7091f932ca95da236d63ab9a4064d6443";
> +      rev = "v2.12";

I am still figuring out how to male this in a not-so-ugly way.
