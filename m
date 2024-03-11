From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Mon, 11 Mar 2024 08:06:07 +0000
Message-ID: <294913.rc1519286492@nixpkgs.nixlore.dev>
In-Reply-To: <294913.patch.41e34b0983a4@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.patch.41e34b0983a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1519286492
X-GitHub-Login: kirillrdy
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

no test ?
