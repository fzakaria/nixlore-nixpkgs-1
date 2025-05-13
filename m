From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Tue, 13 May 2025 09:29:46 +0000
Message-ID: <369540.rc2086359680@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc2078760852@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc2078760852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2086359680
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    homepage = "https://www.satdump.org/";
> +    changelog = "https://github.com/SatDump/SatDump/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [
> +      theverygaming
> +    ];
> +    mainProgram = "satdump";

I think even with the GUI enabled, the CLI version is arguably the 'main' program if it's being run e.g. in `nix run nixpkgs#satdump`
