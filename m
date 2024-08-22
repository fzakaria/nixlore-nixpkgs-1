From: "urocylus" <urocylus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 15:29:40 +0000
Message-ID: <330684.rc1727356091@nixpkgs.nixlore.dev>
In-Reply-To: <330684.rc1727214926@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.rc1727214926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1727356091
X-GitHub-Login: urocylus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Wayland autoclicker";
> +    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
> +    homepage = "https://github.com/phonetic112/wl-clicker";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.Flameopathic ];
> +    mainProgram = "wl-clicker";
> +    platforms = lib.platforms.linux;
> +    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;

it was; understood. thank you for taking me through this process in such detail, sorry for the nubile errors. adjusted.
