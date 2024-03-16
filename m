From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Sat, 16 Mar 2024 17:40:57 +0000
Message-ID: <294913.rc1527206767@nixpkgs.nixlore.dev>
In-Reply-To: <294913.rc1519286492@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.rc1519286492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1527206767
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylablib/default.nix b/pkgs/development/python-modules/pylablib/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pyvisa
> +    pyserial
> +    pyusb
> +    pyqt5
> +    pyqtgraph
> +  ];
> +
> +  doCheck = false;

See `pyft232` [comment](https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1527206625).
