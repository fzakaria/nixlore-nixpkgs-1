From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Wed, 29 Jan 2025 10:41:56 +0000
Message-ID: <376133.rc1933644221@nixpkgs.nixlore.dev>
In-Reply-To: <376133.rc1927054997@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev> <376133.rc1927054997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#discussion_r1933644221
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

yeah you are right. even onnx-simplifier package seems redundant.
