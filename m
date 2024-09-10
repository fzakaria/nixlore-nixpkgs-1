From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Tue, 10 Sep 2024 22:12:37 +0000
Message-ID: <341086.rc1752812142@nixpkgs.nixlore.dev>
In-Reply-To: <341086.r2293850803@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.r2293850803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1752812142
X-GitHub-Login: jtojnar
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

What are the test failures?
