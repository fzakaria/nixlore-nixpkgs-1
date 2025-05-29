From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-kms: refactor
Date: Thu, 29 May 2025 18:12:17 +0000
Message-ID: <409933.rc2114497154@nixpkgs.nixlore.dev>
In-Reply-To: <409933.rc2114445477@nixpkgs.nixlore.dev>
References: <409933@nixpkgs.nixlore.dev> <409933.rc2114445477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409933#discussion_r2114497154
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-kms/default.nix b/pkgs/development/python-modules/google-cloud-kms/default.nix
> @@ -53,11 +54,18 @@ buildPythonPackage rec {
> [...]
> +      "google-cloud-kms-v[0-9.]+)"
> +    ];
> +  };
> +
> +  meta = {
>      description = "Cloud Key Management Service (KMS) API API client library";
>      homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-kms";
>      changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-kms-v${version}/packages/google-cloud-kms/CHANGELOG.md";

Done
