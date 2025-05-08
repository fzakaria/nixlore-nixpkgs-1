From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Thu, 08 May 2025 01:50:54 +0000
Message-ID: <369540.rc2078760852@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2078760852
X-GitHub-Login: nviets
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

When satdump is build withGUI=true, should there be a second or alternate executable for [satdump-ui](https://www.satdump.org/posts/basic-usage/#first-start)?
