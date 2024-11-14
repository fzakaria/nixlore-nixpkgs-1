From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 15:13:06 +0000
Message-ID: <355785.rc1842396707@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842365478@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842365478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842396707
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    '';
> +
> +    meta = with lib; {
> +      description = "Rust In-Memory K-V Store with Redis-Style File Persistence and Secondary Indices";
> +      homepage = "https://gitlab.com/porn-vault/izzy";
> +      license = lib.licenses.gpl3;
> +      maintainers = with maintainers; [ luNeder ];
> +      platforms = [ "x86_64-linux" ];

That's for when you're fetching a binary, right? I was able to compile izzy so that'll no longer be needed, right?
