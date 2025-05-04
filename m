From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxslim: init at 0.1.51
Date: Sun, 04 May 2025 21:40:32 +0000
Message-ID: <404222.rc2072720745@nixpkgs.nixlore.dev>
In-Reply-To: <404222.patch.357aa51d79ef@nixpkgs.nixlore.dev>
References: <404222@nixpkgs.nixlore.dev> <404222.patch.357aa51d79ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404222#discussion_r2072720745
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "onnxslim"
> +  ];
> +
> +  meta = {
> +    description = "OnnxSlim: A Toolkit to Help Optimize Onnx Model";

```suggestion
    description = "Toolkit to Help Optimize Onnx Model";
```
