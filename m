From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.onnx2pytorch: init at 0.5.1
Date: Fri, 14 Mar 2025 02:00:07 +0000
Message-ID: <336354.rc1994556018@nixpkgs.nixlore.dev>
In-Reply-To: <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
References: <336354@nixpkgs.nixlore.dev> <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336354#discussion_r1994556018
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx2pytorch/default.nix b/pkgs/development/python-modules/onnx2pytorch/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # NotImplementedError
> +    "test_instancenorm"
> +    "test_instancenorm_lazy"
> +  ];
> +
> +  meta = {
> +    description = "Transform ONNX model to PyTorch representation";
> +    homepage = "https://github.com/Talmaj/onnx2pytorch";

```suggestion
    homepage = "https://github.com/Talmaj/onnx2pytorch";
    changelog = "https://github.com/Talmaj/onnx2pytorch/releases/tag/v${version}"
```
