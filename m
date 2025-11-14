From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskbook: init at 0.3.0
Date: Fri, 14 Nov 2025 09:46:25 +0000
Message-ID: <410126.rc2526766505@nixpkgs.nixlore.dev>
In-Reply-To: <410126.patch.6b5ef122d075@nixpkgs.nixlore.dev>
References: <410126@nixpkgs.nixlore.dev> <410126.patch.6b5ef122d075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410126#discussion_r2526766505
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskbook/package.nix b/pkgs/by-name/ta/taskbook/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontNpmBuild = true;
> +  dontNpmPrune = true;
> +
> +  npmDepsHash = "sha256-yri0sDDqek3HwLjPE0C43VRfemi5NCDLSZ3FJ8bwmdg=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Could you also fetch this file as a patch from your PR? This will help reduce some repo size
