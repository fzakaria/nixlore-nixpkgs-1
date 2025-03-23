From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-mail: modernize
Date: Sun, 23 Mar 2025 14:24:15 +0000
Message-ID: <390447.rc2009131052@nixpkgs.nixlore.dev>
In-Reply-To: <390447.patch.8d9aef2c9db1@nixpkgs.nixlore.dev>
References: <390447@nixpkgs.nixlore.dev> <390447.patch.8d9aef2c9db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390447#discussion_r2009131052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
> @@ -64,16 +64,15 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };

This can be omitted.
