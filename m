From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sun, 16 Jun 2024 20:13:45 +0000
Message-ID: <288691.rc1641971556@nixpkgs.nixlore.dev>
In-Reply-To: <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1641971556
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://akkuscm.org/";
> +    description = "Language package manager for Scheme";
> +    changelog = "https://gitlab.com/akkuscm/akku/-/raw/v${version}/NEWS.md";
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ marsam ];

You can add me as a maintainer if you want. Lets not add marsam because he has not responded.
