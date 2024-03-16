From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Sat, 16 Mar 2024 17:40:14 +0000
Message-ID: <294913.rc1527206625@nixpkgs.nixlore.dev>
In-Reply-To: <294913.rc1519286264@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.rc1519286264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1527206625
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyft232/default.nix b/pkgs/development/python-modules/pyft232/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyserial
> +    pyusb
> +  ];
> +
> +  doCheck = false;

Hmm.. I could emulate the test here, though additional [libftd2xx package](https://ftdichip.com/drivers/d2xx-drivers/) is needed. Looks like this one is [closed source and might be proprietary](https://www.ftdichip.com/Driver/D2XX/Linux/ReadMe.txt). Not sure if we can package this?
