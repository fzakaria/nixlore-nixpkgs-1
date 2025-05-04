From: "Emiliaaah" <Emiliaaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 15:23:57 +0000
Message-ID: <404038.rc2072644270@nixpkgs.nixlore.dev>
In-Reply-To: <404038.rc2072597358@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.rc2072597358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072644270
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "02a498fc9c9f39e73fa8477e3af1f2032812e98f";
> +    sha256 = "sha256-E43jZwAgkfwbyylmemD+1n+ykDdv1q8TSp4vptUFteE=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -Dpm644 $src/99-finalmouse.rules $out/lib/udev/rules.d/99-finalmouse.rules

I wasn't aware of these hooks, I added them in my latest commit
