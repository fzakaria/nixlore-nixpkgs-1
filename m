From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oku: init at 0.1.1
Date: Sun, 29 Jun 2025 12:31:15 +0000
Message-ID: <416833.rc2173742708@nixpkgs.nixlore.dev>
In-Reply-To: <416833.patch.4c7425d14450@nixpkgs.nixlore.dev>
References: <416833@nixpkgs.nixlore.dev> <416833.patch.4c7425d14450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416833#discussion_r2173742708
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # The icon theme is hardcoded.
> +      --prefix XDG_DATA_DIRS : "$out/share"
> +    )
> +  '';
> +

I think this is not necessary, works without in my test.
