From: "jrhahn" <jrhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.firebase-admin: init at 6.6.0
Date: Wed, 05 Feb 2025 17:04:49 +0000
Message-ID: <375130.rc1943341288@nixpkgs.nixlore.dev>
In-Reply-To: <375130.rc1942036527@nixpkgs.nixlore.dev>
References: <375130@nixpkgs.nixlore.dev> <375130.rc1942036527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375130#discussion_r1943341288
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-localserver
> +    pytest-mock
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;
> +

Somehow this test passes when I run it on the original code but not when running ```nix-build -A python3Packages.firebase-admin```. Do you know what could be the reason?
