From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Fri, 09 May 2025 01:25:23 +0000
Message-ID: <404242.rc2080735490@nixpkgs.nixlore.dev>
In-Reply-To: <404242.rc2072770651@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.rc2072770651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2080735490
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = pname;
> +      icon = pname;

Removed it from both.
