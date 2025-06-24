From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkg: init at 0.11.0
Date: Tue, 24 Jun 2025 15:08:37 +0000
Message-ID: <418895.rc2164283386@nixpkgs.nixlore.dev>
In-Reply-To: <418895.patch.c8d1798e6fde@nixpkgs.nixlore.dev>
References: <418895@nixpkgs.nixlore.dev> <418895.patch.c8d1798e6fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418895#discussion_r2164283386
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkg/package.nix b/pkgs/by-name/wk/wkg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-l8ArzujFirquSKMDkcoP8KukLFCRB7U8BejzMGUD59Y=";
> +  };
> +
> +  cargoHash = "sha256-ngVnF2eLZfa4ziliAaJOmu5YbnetEovH66kWXp2w1gY=";
> +
> +  # A large number of tests require Internet access in order to function.
> +  doCheck = false;
> +

versionCheckHook?
