From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:35:31 +0000
Message-ID: <381975.rc1955746625@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1955718099@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1955718099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955746625
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Python bindings to Zstandard (zstd) compression library";
> +    homepage = "https://pyzstd.readthedocs.io";
> +    changelog = "https://github.com/Rogdham/pyzstd/blob/${version}/CHANGELOG.md";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ PopeRigby ];

I added myself to the maintainers list rather than removing the `with` here
