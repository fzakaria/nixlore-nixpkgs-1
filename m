From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 17:22:51 +0000
Message-ID: <416560.rc2147032940@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147032940
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +        for size in 16 22 24 32 36 48 64 72 96 128 192 256 512 1024; do
> +            mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +            magick $src/assets/icons/logo.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/Interstellar.png
> +        done
> +    '';
> +
> +    meta = {
> +        description = "An app for Mbin/Lemmy/PieFed, connecting you to the fediverse.";

updated
