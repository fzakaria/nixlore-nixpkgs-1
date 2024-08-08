From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 19:17:39 +0000
Message-ID: <333058.rc1710138645@nixpkgs.nixlore.dev>
In-Reply-To: <333058.rc1709683714@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.rc1709683714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1710138645
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  k5test,
> +  pytestCheckHook,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "krb5";
> +  version = "0.6.0";

Done
