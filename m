From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keet: 1.2.1 -> 2.2.0
Date: Mon, 08 Jul 2024 17:31:38 +0000
Message-ID: <308337.rc1669027900@nixpkgs.nixlore.dev>
In-Reply-To: <308337.patch.ac2228989a84@nixpkgs.nixlore.dev>
References: <308337@nixpkgs.nixlore.dev> <308337.patch.ac2228989a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308337#discussion_r1669027900
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/keet/default.nix b/pkgs/applications/networking/instant-messengers/keet/default.nix
> @@ -1,23 +1,30 @@
> [...]
> +    inherit pname version;
> +    src = "${src}/Keet.AppImage";
> +  };
>  in appimageTools.wrapType2 {
> -  inherit src pname version;
> +  inherit pname version;
> +
> +  src = "${src}/Keet.AppImage";

How do we feel about this being an IFD?
