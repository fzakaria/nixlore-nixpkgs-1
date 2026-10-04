From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Sun, 04 Oct 2026 02:28:25 +0000
Message-ID: <544377.rc4175833543@nixpkgs.nixlore.dev>
In-Reply-To: <544377.patch.fe08ca5a2976@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.patch.fe08ca5a2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r4175833543
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004022825.KU6eb2T-a-8Ui8Fyl31H_-xq3g8MJblit7HkIW74KKk@z>

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -62,6 +62,7 @@ in
>        # See https://github.com/coastalwhite/lemurs/issues/166
>        setLoginUid = false;
>        enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
> +      oo7.enable = lib.mkDefault config.services.oo7.enable;

This whole thing needs to be a substack of login. See greetd module.
