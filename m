From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisicalsdk: init at 1.0.8
Date: Sat, 10 May 2025 21:32:31 +0000
Message-ID: <405924.rc2083293906@nixpkgs.nixlore.dev>
In-Reply-To: <405924.patch.a9cc4571d9ad@nixpkgs.nixlore.dev>
References: <405924@nixpkgs.nixlore.dev> <405924.patch.a9cc4571d9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405924#discussion_r2083293906
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infisicalsdk/package.nix b/pkgs/by-name/in/infisicalsdk/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dependencies = with python3Packages; [
> +    python-dateutil
> +    aenum
> +    requests
> +    boto3
> +    botocore
> +  ];
> +

can you add `pythonImportsCheck = [ "infisical_sdk" ];`? Also there doesn't seems to be any tests, so `doCheck = false;`
