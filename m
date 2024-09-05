From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Thu, 05 Sep 2024 07:55:20 +0000
Message-ID: <339631.rc1744988959@nixpkgs.nixlore.dev>
In-Reply-To: <339631.rc1744926987@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev> <339631.rc1744926987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#discussion_r1744988959
X-GitHub-Login: alyssais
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

Ah thanks! How does that look?
