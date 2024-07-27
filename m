From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Sat, 27 Jul 2024 13:40:48 +0000
Message-ID: <319137.rc1693959892@nixpkgs.nixlore.dev>
In-Reply-To: <319137.rc1635487556@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev> <319137.rc1635487556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1693959892
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -6,6 +6,9 @@
>  , abseil-cpp
>  , cmake
>  , eigen
> +, flatbuffers

Well, see https://github.com/NixOS/nixpkgs/pull/330416
