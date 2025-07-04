From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.schedula: init at 1.5.62
Date: Fri, 04 Jul 2025 09:47:55 +0000
Message-ID: <421536.rc2184893840@nixpkgs.nixlore.dev>
In-Reply-To: <421536.rc2179954202@nixpkgs.nixlore.dev>
References: <421536@nixpkgs.nixlore.dev> <421536.rc2179954202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421536#discussion_r2184893840
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schedula/default.nix b/pkgs/development/python-modules/schedula/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  meta = {
> +    description = "Smart function scheduler for dynamic flow-based programming";
> +    homepage = "https://github.com/vinci1it2000/schedula";
> +    changelog = "https://github.com/vinci1it2000/schedula/blob/v${version}/CHANGELOG.rst";
> +    license = lib.licenses.eupl11;
> +    maintainers = with lib.maintainers; [ flokli ];
> +    # at least some tests fail on Darwin
> +    platforms = lib.platforms.linux;

I think it's fine, it's usually not that verbose on other packages either.
