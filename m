From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Thu, 23 Jan 2025 14:18:38 +0000
Message-ID: <376133.rc1927054997@nixpkgs.nixlore.dev>
In-Reply-To: <376133.patch.0cca31858b52@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev> <376133.patch.0cca31858b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#discussion_r1927054997
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9648,6 +9648,10 @@ self: super: with self; {
>  
>    onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
>  
> +  onnxsim = callPackage ../development/python-modules/onnxsim { };
> +
> +  onnx-simplifier = callPackage ../development/python-modules/onnxsim { };

this is because there are two pypi entries for this package ([onnxsim](https://pypi.org/project/onnxsim/) and [onnx-simplifier](https://pypi.org/project/onnx-simplifier/))
