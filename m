From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.10.3 -> 1.11.0
Date: Thu, 01 May 2025 17:39:57 +0000
Message-ID: <400841.rc2070568304@nixpkgs.nixlore.dev>
In-Reply-To: <400841.patch.7c09dad10e75@nixpkgs.nixlore.dev>
References: <400841@nixpkgs.nixlore.dev> <400841.patch.7c09dad10e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400841#discussion_r2070568304
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
> @@ -127,13 +73,13 @@ let
> [...]
> +          version = "1.11.0";
>  
>            src = fetchFromGitHub {
>              owner = "OctoPrint";
>              repo = "OctoPrint";
>              rev = version;
> -            hash = "sha256-BToW1/AcQ01OK7RWZrkstX2M4+uKuL/wFB6HGkVUflk=";
> +            hash = "sha256-HvIMssPpRhzG//eyf0SfM5ddTUMr82F4ZS7c9tp88qw=";

This is giving a hash mismatch.
