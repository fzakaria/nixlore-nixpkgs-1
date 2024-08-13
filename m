From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Tue, 13 Aug 2024 23:28:32 +0000
Message-ID: <333058.rc1716093306@nixpkgs.nixlore.dev>
In-Reply-To: <333058.rc1714003426@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.rc1714003426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1716093306
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    k5test
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "krb5" ];
> +
> +  meta = with lib; {
> +    description = "Kerberos API bindings for Python";

Done.
