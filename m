From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.torch-geometric: init at 2.6.1, python312Packages.compressai: 1.2.4 -> 1.2.6
Date: Wed, 02 Oct 2024 17:52:15 +0000
Message-ID: <345934.rc1784970689@nixpkgs.nixlore.dev>
In-Reply-To: <345934.rc1784801798@nixpkgs.nixlore.dev>
References: <345934@nixpkgs.nixlore.dev> <345934.rc1784801798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345934#discussion_r1784970689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      protobuf
> +      pytorch-lightning
> +      yacs
> +    ];
> +    modelhub = [
> +      huggingface-hub
> +    ];
> +    test = [

Now yes.
I didn't add `onnx` and `onnxruntime` to the `nativeCheckInputs` as it made no difference.
