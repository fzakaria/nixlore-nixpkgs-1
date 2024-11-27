From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parca: init at 0.22.0
Date: Wed, 27 Nov 2024 17:54:35 +0000
Message-ID: <359635.rc1861065261@nixpkgs.nixlore.dev>
In-Reply-To: <359635.rc1861057638@nixpkgs.nixlore.dev>
References: <359635@nixpkgs.nixlore.dev> <359635.rc1861057638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359635#discussion_r1861065261
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parca/package.nix b/pkgs/by-name/pa/parca/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-iuTlKUmugRum0qZRhuw0FR13iE2qrQegTgwpAvgJSXk=";
> +  };
> +
> +  ui = stdenv.mkDerivation rec {
> +    inherit version;
> +    pname = "parca-ui";
> +    src = "${parca-src}/ui";
> +    npmDepsHash = "";

Fixed! thanks!
