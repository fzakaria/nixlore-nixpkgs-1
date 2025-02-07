From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breezex-cursor: init at 2.0.1
Date: Fri, 07 Feb 2025 23:52:01 +0000
Message-ID: <356086.rc1947333612@nixpkgs.nixlore.dev>
In-Reply-To: <356086.patch.f2733ff74788@nixpkgs.nixlore.dev>
References: <356086@nixpkgs.nixlore.dev> <356086.patch.f2733ff74788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356086#discussion_r1947333612
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breezex-cursor/package.nix b/pkgs/by-name/br/breezex-cursor/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Extended KDE cursor theme, inspired by KDE Breeze";
> +    homepage = "https://github.com/ful1e5/BreezeX_Cursor";

add changelog
