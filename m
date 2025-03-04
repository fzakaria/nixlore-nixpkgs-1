From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] azure-cli: 2.69.0 -> 2.70.0
Date: Tue, 04 Mar 2025 08:06:14 +0000
Message-ID: <386935.rc1978843581@nixpkgs.nixlore.dev>
In-Reply-To: <386935.patch.2c5edad712b9@nixpkgs.nixlore.dev>
References: <386935@nixpkgs.nixlore.dev> <386935.patch.2c5edad712b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386935#discussion_r1978843581
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-deviceid/default.nix b/pkgs/development/python-modules/py-deviceid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "deviceid"
> +  ];
> +
> +  meta = {
> +    description = "A simple library to get or create a unique device id for a device in Python";
> +    homepage = "https://pypi.org/project/py-deviceid/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

`meta.maintainers must be set for new packages.`
