From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Mon, 08 Jul 2024 15:31:31 +0000
Message-ID: <324113.rc1668857903@nixpkgs.nixlore.dev>
In-Reply-To: <324113.rc1667382814@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.rc1667382814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1668857903
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/shaderc-patched.nix b/pkgs/by-name/pc/pcsx2/shaderc-patched.nix
> @@ -1,20 +1,35 @@
> [...]
> +in
>  shaderc.overrideAttrs (old: {
> +  inherit version;
>    pname = "shaderc-patched-for-pcsx2";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "shaderc";
> +    rev = "v${version}";

Is this causing bugs?
