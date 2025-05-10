From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisicalsdk: init at 1.0.8
Date: Sat, 10 May 2025 21:31:29 +0000
Message-ID: <405924.rc2083293780@nixpkgs.nixlore.dev>
In-Reply-To: <405924.patch.a9cc4571d9ad@nixpkgs.nixlore.dev>
References: <405924@nixpkgs.nixlore.dev> <405924.patch.a9cc4571d9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405924#discussion_r2083293780
X-GitHub-Login: Sigmanificient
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

`pyproject.toml` has the license set has `NoLicense`:
> https://github.com/Infisical/python-sdk-official/blob/eaf1f8225ddc14a5d35bfc35be0e519b8b8ae6f8/pyproject.toml#L6
