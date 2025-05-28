From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange-json: init at version 2.0.0
Date: Wed, 28 May 2025 09:04:57 +0000
Message-ID: <411337.rc2111337364@nixpkgs.nixlore.dev>
In-Reply-To: <411337.rc2110581151@nixpkgs.nixlore.dev>
References: <411337@nixpkgs.nixlore.dev> <411337.rc2110581151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411337#discussion_r2111337364
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "melange-community";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-vgcvPRc2vEHE1AtHyttvs1T0LcoeTOFfmPUCz95goT0=";
> +  };
> +
> +  nativeBuildInputs = [ melange ];
> +  propagatedBuildInputs = [

Indeed, not necessary, I wrote that force of habits. Fixed in newest commit.
