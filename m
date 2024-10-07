From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92
Date: Mon, 07 Oct 2024 11:09:11 +0000
Message-ID: <347052.rc1790010858@nixpkgs.nixlore.dev>
In-Reply-To: <347052.patch.a09e225c2d0a@nixpkgs.nixlore.dev>
References: <347052@nixpkgs.nixlore.dev> <347052.patch.a09e225c2d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347052#discussion_r1790010858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  tqdm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deepface";
> +  version = "0.0.92";
> +  pyproject = true;
> +  build-system = [ setuptools ];

```suggestion
```
