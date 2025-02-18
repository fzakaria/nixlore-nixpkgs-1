From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 20:50:57 +0000
Message-ID: <371541.rc1960573322@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960573322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "petl"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/petl-developers/petl";
> +    changelog = "https://github.com/petl-developers/petl/releases/tag/${src.tag}/CHANGELOG.md";

doesn't exist
