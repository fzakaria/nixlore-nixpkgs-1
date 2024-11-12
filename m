From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Tue, 12 Nov 2024 14:19:22 +0000
Message-ID: <355231.rc1838186137@nixpkgs.nixlore.dev>
In-Reply-To: <355231.rc1837008859@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev> <355231.rc1837008859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#discussion_r1838186137
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater {
> +    allowedVersions = "\\.";
> +    ignoredVersions = "-android$";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://minetest.net/";

The migration is done, let's change it to luanti.org
