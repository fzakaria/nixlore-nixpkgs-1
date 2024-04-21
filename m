From: "msladecek" <msladecek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonld-cli: init at 2.0.0
Date: Sun, 21 Apr 2024 12:14:01 +0000
Message-ID: <305378.rc1573732006@nixpkgs.nixlore.dev>
In-Reply-To: <305378.rc1573195356@nixpkgs.nixlore.dev>
References: <305378@nixpkgs.nixlore.dev> <305378.rc1573195356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305378#discussion_r1573732006
X-GitHub-Login: msladecek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jsonld-cli/default.nix b/pkgs/tools/misc/jsonld-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  npmDepsHash = "sha256-6oQKHeX5P2UsXRFK7ZwmJYasuNT5Ch/bYCIUAXq5zUM=";
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "JSON-LD command line interface tool";
> +    homepage = "https://github.com/digitalbazaar/jsonld-cli";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ msladecek ];

done
