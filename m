From: "Liam-Weitzel" <Liam-Weitzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maplestory-cursor: init at 1.0.0
Date: Sat, 12 Jul 2025 20:13:42 +0000
Message-ID: <424590.rc2202902311@nixpkgs.nixlore.dev>
In-Reply-To: <424590.rc2202893689@nixpkgs.nixlore.dev>
References: <424590@nixpkgs.nixlore.dev> <424590.rc2202893689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424590#discussion_r2202902311
X-GitHub-Login: Liam-Weitzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/share/icons
> +    mv $out/Maple $out/share/icons
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Maplestory cursor theme for x11 & wayland";

done
