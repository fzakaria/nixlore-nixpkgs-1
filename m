From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugin-pijul: init at 0.1.4
Date: Tue, 03 Sep 2024 19:43:52 +0000
Message-ID: <298698.rc1742589959@nixpkgs.nixlore.dev>
In-Reply-To: <298698.patch.7f17e857c2e4@nixpkgs.nixlore.dev>
References: <298698@nixpkgs.nixlore.dev> <298698.patch.7f17e857c2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298698#discussion_r1742589959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  buildInputs = [
> +    boost
> +    howard-hinnant-date
> +    nix
> +  ];
> +
> +  meta = {

meta should be last
