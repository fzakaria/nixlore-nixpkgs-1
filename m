From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Wed, 27 Dec 2023 15:53:53 +0000
Message-ID: <276491.rc1437122199@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1436153020@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1436153020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1437122199
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "wonder";
> +    repo = "colstr";
> +    rev = version;
> +    hash = "sha256-0V2S/yYu5L7qxkT4Zf18x9+cHoPMztFmgSywpxF8QqA=";
> +  };
> +
> +  nativeBuildInputs = [ gcc ];
> +  buildPhase = ''

split up the phases now…
How would you remove the compilation command? There is no makefile.
