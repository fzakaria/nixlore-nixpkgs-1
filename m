From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marwaita: 20.1 -> 20.2-unstable-2024-07-01
Date: Tue, 02 Jul 2024 14:57:56 +0000
Message-ID: <323803.rc1662700383@nixpkgs.nixlore.dev>
In-Reply-To: <323803.patch.3fccc915ef1c@nixpkgs.nixlore.dev>
References: <323803@nixpkgs.nixlore.dev> <323803.patch.3fccc915ef1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323803#discussion_r1662700383
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita/package.nix b/pkgs/by-name/ma/marwaita/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "marwaita";
> -  version = "20.1";
> +  version = "20.2-unstable-2024-07-01";

it seems this has been tagged [here](https://github.com/darkomarko42/Marwaita/releases/tag/20.2). this applies to #323893, #323798, and #323801 as well
