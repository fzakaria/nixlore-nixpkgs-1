From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empty-epsilon: 2024.06.20 -> 2024.08.09
Date: Sat, 02 Nov 2024 02:46:55 +0000
Message-ID: <353008.rc1826454374@nixpkgs.nixlore.dev>
In-Reply-To: <353008.patch.b4832813864c@nixpkgs.nixlore.dev>
References: <353008@nixpkgs.nixlore.dev> <353008.patch.b4832813864c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353008#discussion_r1826454374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
> @@ -22,7 +22,7 @@ let
>        owner = "daid";
>        repo = "SeriousProton";
>        rev = "EE-${version.seriousproton}";
> -      hash = "sha256-byLk4ukpj+s74+3K+1wzRTXhe4pKkH0pOSYeVs94muc=";
> +      hash = "sha256-B7BUe5rtN/eABJwkuSyn+h1lIHuV/tZUNcGXTyaWIr4=";
>      };
>  
>      nativeBuildInputs = [ cmake ];

line 55 should be sha256-DxaasUyJa8n0ha8RqAfEnqCVELs5Or0zvIOgcK75TnU=, right?
