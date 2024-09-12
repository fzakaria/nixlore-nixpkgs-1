From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Thu, 12 Sep 2024 11:19:05 +0000
Message-ID: <341086.rc1756659577@nixpkgs.nixlore.dev>
In-Reply-To: <341086.rc1752812142@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.rc1752812142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1756659577
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -17,6 +17,7 @@
>  , libusb1
>  , glib
>  , gettext
> +, polkit
>  , systemd
>  , nixosTests

I've included the upstream patches that fix the integration tests with polkit, with them the tests pass as expected.
