From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Mon, 11 Mar 2024 08:05:52 +0000
Message-ID: <294913.rc1519286264@nixpkgs.nixlore.dev>
In-Reply-To: <294913.patch.fb91078b8095@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.patch.fb91078b8095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1519286264
X-GitHub-Login: kirillrdy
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

no tests ?
