From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sat, 06 Apr 2024 11:24:04 +0000
Message-ID: <294716.rc1554569383@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1554569226@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1554569226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1554569383
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";
> +    };
> +
> +  buildInputs = [
> +   gtk3
> +   glib
> +   gsettings-desktop-schemas

Is there a source that I can find to help me figure out what goes in `nativeBuildInputs` vs `buildInputs`?

EDIT: nvm, just found [this](https://gist.github.com/CMCDragonkai/45359ee894bc0c7f90d562c4841117b5)
