From: "zazedd" <zazedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.get-activity: init at 2.0.1
Date: Fri, 12 Jul 2024 10:36:39 +0000
Message-ID: <326265.rc1675662921@nixpkgs.nixlore.dev>
In-Reply-To: <326265.rc1675656817@nixpkgs.nixlore.dev>
References: <326265@nixpkgs.nixlore.dev> <326265.rc1675656817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326265#discussion_r1675662921
X-GitHub-Login: zazedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/get-activity/default.nix b/pkgs/development/ocaml-modules/get-activity/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "get-activity";
> +  inherit (get-activity-lib) version src;
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [

There was no `META` file, so that got me confused. Thanks!
