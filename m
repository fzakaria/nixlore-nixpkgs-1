From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Mon, 17 Feb 2025 13:35:53 +0000
Message-ID: <371541.rc1958254580@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1958254580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    homepage = "https://github.com/petl-developers/petl";
> +    description = "Python Extract Transform and Load Tables of Data";
> +    longDescription = ''
> +      A general purpose Python package for extracting, transforming and loading
> +      tables of data.
> +    '';
> +    license = lib.licenses.mit;
> +    mainProgram = "petl";

Missing maintainer
