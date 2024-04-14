From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Sun, 14 Apr 2024 17:41:11 +0000
Message-ID: <304069.rc1564831212@nixpkgs.nixlore.dev>
In-Reply-To: <304069.rc1564827845@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev> <304069.rc1564827845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#discussion_r1564831212
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -151,6 +150,7 @@ effectiveStdenv.mkDerivation rec {
>    ]);
>  
>    nativeCheckInputs = lib.optionals pythonSupport (with python3Packages; [
> +    gtest

done
