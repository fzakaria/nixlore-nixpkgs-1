From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Thu, 05 Sep 2024 07:13:18 +0000
Message-ID: <339631.rc1744926987@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#discussion_r1744926987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -44,14 +44,13 @@ buildPythonPackage rec {
>  
>    buildInputs = [
>      abseil-cpp
> -    protobuf
> +    python-protobuf

The matching protobuf version should be taken from passthru https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/protobuf/4.nix#L119
