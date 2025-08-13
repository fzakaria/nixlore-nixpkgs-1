From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Wed, 13 Aug 2025 04:33:52 +0000
Message-ID: <423224.rc2272042953@nixpkgs.nixlore.dev>
In-Reply-To: <423224.rc2210896073@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev> <423224.rc2210896073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#discussion_r2272042953
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
> @@ -3,8 +3,9 @@
>    stdenv,
>    fetchurl,
>    graalvmPackages,
> +  onnxruntime,

Thanks @SuperSandro2000, we were both wondering about that!
