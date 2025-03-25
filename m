From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mni_autoreg: unstable-2022-05-20 -> 0.99.70-unstable-2024-10-04, unbreak on GCC 14
Date: Tue, 25 Mar 2025 21:23:23 +0000
Message-ID: <392153.rc2012960046@nixpkgs.nixlore.dev>
In-Reply-To: <392153.patch.4bff863c27be@nixpkgs.nixlore.dev>
References: <392153@nixpkgs.nixlore.dev> <392153.patch.4bff863c27be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392153#discussion_r2012960046
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mni_autoreg/package.nix b/pkgs/by-name/mn/mni_autoreg/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "mni_autoreg";
> -  version = "unstable-2022-05-20";
> +  version = "0-unstable-2024-10-04";

shouldn't this be 0.99.70-unstable-<...>?
