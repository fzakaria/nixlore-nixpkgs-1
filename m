From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdeconnect-macos: init at master-5196-macos
Date: Mon, 14 Jul 2025 11:35:54 +0000
Message-ID: <425048.rc2204680113@nixpkgs.nixlore.dev>
In-Reply-To: <425048.patch.e8bcdcdb4153@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev> <425048.patch.e8bcdcdb4153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048#discussion_r2204680113
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdeconnect-macos/package.nix b/pkgs/by-name/kd/kdeconnect-macos/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        - Remote input: Use your phone as a touchpad and keyboard
> +        - Multimedia remote control
> +        - WiFi connection: No USB wire or Bluetooth needed
> +        - RSA 2048-bit encryption
> +      '';
> +      homepage = "https://kdeconnect.kde.org/";
> +      changelog = "https://kde.org/announcements/gear/${version} /";
> +      license = licenses.gpl2Plus;

3. The program is under a libre license, why not build from source?
