From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Sun, 09 Feb 2025 18:14:42 +0000
Message-ID: <379111.rc1948162795@nixpkgs.nixlore.dev>
In-Reply-To: <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1948162795
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  configureFlags = [
> +    "--enable-openssl"
> +    "--with-modules=mod_sftp"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {

please remove with lib
