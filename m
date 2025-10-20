From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Mon, 20 Oct 2025 05:09:23 +0000
Message-ID: <346413.rc2443826176@nixpkgs.nixlore.dev>
In-Reply-To: <346413.patch.28f2515668c4@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev> <346413.patch.28f2515668c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#discussion_r2443826176
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    importlib-resources
> +  ];
> +
> +  propagatedNativeBuildInputs = [
> +    libusb1
> +  ];

What is the idea here? Dependent packages needs to use libusb1 at buildtime? Could you add a small comment maybe?

Also, how valuable are the tests if they are not being run?
