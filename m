From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Thu, 21 Nov 2024 16:13:46 +0000
Message-ID: <303669.rc1852438686@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1852438686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,70 +1,100 @@
> [...]
> -
> -  dev = with python310Packages; let
> -    plover_stroke = mkDerivationWith buildPythonPackage rec {
> -      pname = "plover_stroke";
> -      version = "1.1.0";
> +  stable = throw
> +    "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05
> +

I think we can drop this alias at this point
