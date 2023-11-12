From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 13.0.0 -> 14.0.1
Date: Sun, 12 Nov 2023 19:10:18 +0000
Message-ID: <266814.rc1390465116@nixpkgs.nixlore.dev>
In-Reply-To: <266814.patch.e3cef0f03624@nixpkgs.nixlore.dev>
References: <266814@nixpkgs.nixlore.dev> <266814.patch.e3cef0f03624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266814#discussion_r1390465116
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -115,15 +115,10 @@ stdenv.mkDerivation rec {
> [...]
> -    hash = "sha256-71hAwJ0cGvpwK/ibeeQt82e9uqxcu9sM1rPtPENMPfs=";
> +    rev = "v0.27.0";
> +    hash = "sha256-wptEAXembah04pzqAz6UHeUxp+jMf6Lh/IdyuIhy/a8=";
>    };
>  
> -  patches = [
> -    # Protobuf switched to lower case project name.
> -    ./cmake-find-protobuf.patch

Need to remove the file.
