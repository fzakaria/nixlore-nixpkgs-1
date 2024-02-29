From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Thu, 29 Feb 2024 11:57:15 +0000
Message-ID: <271493.rc1507461355@nixpkgs.nixlore.dev>
In-Reply-To: <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1507461355
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      done
> +    '';
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHash = {
> +      x86_64-linux = "sha256-Q1VyEUFeUrcyGkMDl360839QHfzSbbWthqj6akYaP+k=";
> +    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

does this mean only `x86_64-linux` is supported for this package?
