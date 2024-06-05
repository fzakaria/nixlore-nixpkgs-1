From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyaudiosync: init at 1.1.1
Date: Wed, 05 Jun 2024 14:44:46 +0000
Message-ID: <316606.rc1627928443@nixpkgs.nixlore.dev>
In-Reply-To: <316606.rc1624782524@nixpkgs.nixlore.dev>
References: <316606@nixpkgs.nixlore.dev> <316606.rc1624782524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316606#discussion_r1627928443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +        install -Dm755 "$src/assets/icons/easyaudiosync.svg" "$out/share/icons/hicolor/scalable/apps/${pname}.svg"
> +      ''
> +    )
> +    + ''
> +      runHook postInstall
> +    '';
> +
> +  desktopItems = lib.optional isLinux [

yes, exactly
