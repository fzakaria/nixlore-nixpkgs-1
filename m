From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosd-xft: init at 1.1.0
Date: Sat, 31 May 2025 04:44:49 +0000
Message-ID: <412244.rc2117242731@nixpkgs.nixlore.dev>
In-Reply-To: <412244.patch.565ca5671681@nixpkgs.nixlore.dev>
References: <412244@nixpkgs.nixlore.dev> <412244.patch.565ca5671681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412244#discussion_r2117242731
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xosd-xft/package.nix b/pkgs/by-name/xo/xosd-xft/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  versionCheckProgramArgs = [ "--help" ];
> +
> +  updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Show text content with Xft/TTF fonts on X11 display";
> +    homepage = "https://github.com/kdmurthy/libxosd-xft";
> +    license = lib.licenses.gpl3;

How did you tell if it's gpl3Only or gpl3Plus?
