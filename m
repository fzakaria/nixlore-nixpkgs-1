From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisicalsdk: init at 1.0.8
Date: Sun, 11 May 2025 06:44:40 +0000
Message-ID: <405924.rc2083424609@nixpkgs.nixlore.dev>
In-Reply-To: <405924.rc2083293780@nixpkgs.nixlore.dev>
References: <405924@nixpkgs.nixlore.dev> <405924.rc2083293780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405924#discussion_r2083424609
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infisicalsdk/package.nix b/pkgs/by-name/in/infisicalsdk/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    boto3
> +    botocore
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Infisical/python-sdk-official";
> +    description = "Infisical Python SDK";
> +    license = lib.licenses.unfree;

I followed the guide [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs).

> If there is no upstream license, meta.license should default to lib.licenses.unfree.
