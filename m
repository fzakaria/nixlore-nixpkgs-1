From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rp2040js: init at 1.1.1
Date: Wed, 04 Jun 2025 07:39:50 +0000
Message-ID: <413734.rc2125904147@nixpkgs.nixlore.dev>
In-Reply-To: <413734.patch.c6601b36d38f@nixpkgs.nixlore.dev>
References: <413734@nixpkgs.nixlore.dev> <413734.patch.c6601b36d38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413734#discussion_r2125904147
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp2040js/package.nix b/pkgs/by-name/rp/rp2040js/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    description = "Raspberry Pi Pico (RP2040) Emulator";
> +    homepage = "https://github.com/wokwi/rp2040js";
> +    changelog = "https://github.com/wokwi/rp2040js/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [
> +      lib.maintainers.baileylu
> +    ];
> +    platforms = lib.platforms.all;

Platforms is set by default to the platforms of nodejs, so you don't have to explicitly set it.
