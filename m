From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92
Date: Tue, 08 Oct 2024 10:02:19 +0000
Message-ID: <347052.rc1791586129@nixpkgs.nixlore.dev>
In-Reply-To: <347052.patch.ac767928f474@nixpkgs.nixlore.dev>
References: <347052@nixpkgs.nixlore.dev> <347052.patch.ac767928f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347052#discussion_r1791586129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "mtcnn" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "MTCNN face detection implementation for TensorFlow, as a PIP package";

```suggestion
    description = "MTCNN face detection implementation for TensorFlow";
```
