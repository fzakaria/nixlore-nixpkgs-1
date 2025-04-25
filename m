From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Fri, 25 Apr 2025 21:52:44 +0000
Message-ID: <400723.rc2060935469@nixpkgs.nixlore.dev>
In-Reply-To: <400723.rc2060906672@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev> <400723.rc2060906672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#discussion_r2060935469
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    repo = "MLV-App";
> +    rev = "QTv${finalAttrs.version}";
> +    sha256 = "sha256-boYnIGDowV4yRxdE98U5ngeAwqi5HTRDFh5gVwW/kN8=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ilia3101/MLV-App/commit/b7643b1031955f085ade30e27974ddd889a4641f.patch";

This is the part where I putted the `not sure`, because I recall being said it was better, but I don't remember why :<

so can discard it, but if anyone has a definite answer, would be nice to know
