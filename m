From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: support aquacell component
Date: Sun, 14 Jul 2024 21:46:30 +0000
Message-ID: <327185.rc1677210369@nixpkgs.nixlore.dev>
In-Reply-To: <327185.patch.e649bb884f95@nixpkgs.nixlore.dev>
References: <327185@nixpkgs.nixlore.dev> <327185.patch.e649bb884f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327185#discussion_r1677210369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioaquacell/default.nix b/pkgs/development/python-modules/aioaquacell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    aws-request-signer
> +    botocore
> +    requests-aws4auth
> +    pycognito
> +  ];
> +
> +  pythonImportsCheck = [ "aioaquacell" ];
> +

Enable tests with pytestCheckHook (or unnittestCheckHook if that doesn't work).
