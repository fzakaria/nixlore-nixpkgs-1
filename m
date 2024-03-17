From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Sun, 17 Mar 2024 09:57:05 +0000
Message-ID: <294913.rc1527461093@nixpkgs.nixlore.dev>
In-Reply-To: <294913.rc1519286264@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.rc1519286264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1527461093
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

it's ok to disable tests, just good to leave a comment explaining the reason
