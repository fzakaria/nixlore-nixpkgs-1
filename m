From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyboard-layout-editor: init at 0-unstable-2019-05-14
Date: Sun, 15 Dec 2024 13:47:20 +0000
Message-ID: <353165.rc1885711179@nixpkgs.nixlore.dev>
In-Reply-To: <353165.rc1885703417@nixpkgs.nixlore.dev>
References: <353165@nixpkgs.nixlore.dev> <353165.rc1885703417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353165#discussion_r1885711179
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyboard-layout-editor/package.nix b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    description = "Keyboard layout editor for XKB";
> +    homepage = "https://github.com/vgresak/keyboard-layout-editor";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fliegendewurst ];
> +    mainProgram = "keyboard-layout-editor";
> +    platforms = jdk.meta.platforms;

Adding `broken = stdenv.hostPlatform.isAarch64;` might be good enough...
