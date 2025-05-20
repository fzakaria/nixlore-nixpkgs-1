From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labelbox: 6.6.0 -> 6.10.0
Date: Tue, 20 May 2025 12:10:22 +0000
Message-ID: <407797.rc2097791032@nixpkgs.nixlore.dev>
In-Reply-To: <407797.patch.7b2772c14dbb@nixpkgs.nixlore.dev>
References: <407797@nixpkgs.nixlore.dev> <407797.patch.7b2772c14dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407797#discussion_r2097791032
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -29,19 +28,37 @@
> [...]
>      owner = "Labelbox";
>      repo = "labelbox-python";
>      tag = "v.${version}";
> -    hash = "sha256-aMJJZ9ONnjFK/J4pyLTFQox/cC8ij85IYNlJTFrfV2I=";
> +    hash = "sha256-EstHsY9yFeUhQAx3pgvKk/o3EMkr3JeHDDg/p6meDIE=";
> +  };
> +
> +  lbox-clients = buildPythonPackage {

please enable the test (maybe unittestCheckHook)
