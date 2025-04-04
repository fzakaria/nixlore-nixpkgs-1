From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: init at 0.19.0
Date: Fri, 04 Apr 2025 16:31:15 +0000
Message-ID: <396063.rc2029120223@nixpkgs.nixlore.dev>
In-Reply-To: <396063.rc2029094293@nixpkgs.nixlore.dev>
References: <396063@nixpkgs.nixlore.dev> <396063.rc2029094293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396063#discussion_r2029120223
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preBuild
> +    ./build.sh
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -m555 -D bin/bashunit $out/bin/bashunit

@emaryn True that :+1: . I changed it back to 755. Thank you for the quick review.
