From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange-json: init at version 2.0.0
Date: Wed, 28 May 2025 09:05:24 +0000
Message-ID: <411337.rc2111338227@nixpkgs.nixlore.dev>
In-Reply-To: <411337.rc2110580903@nixpkgs.nixlore.dev>
References: <411337@nixpkgs.nixlore.dev> <411337.rc2110580903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411337#discussion_r2111338227
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "melange-json";
> +  version = "2.0.0";
> +  src = fetchFromGitHub {
> +    owner = "melange-community";
> +    repo = pname;
> +    rev = version;

Fixed in latest commit (is the switch to rev from tag is documented somewhere?)
