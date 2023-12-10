From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 12:05:21 +0000
Message-ID: <272353.rc1421737843@nixpkgs.nixlore.dev>
In-Reply-To: <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421737843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,82 @@
> [...]
> -
>    meta = with lib; {
> -    platforms = platforms.linux ++ platforms.darwin;
> -    license = licenses.lgpl21;
> -    homepage = "https://libproxy.github.io/libproxy/";
>      description = "A library that provides automatic proxy configuration management";
> +    homepage = "https://libproxy.github.io/libproxy/";
> +    license = licenses.lgpl21;

Looks like `lgpl21Plus` now:

https://github.com/libproxy/libproxy/blob/42b58efd268bc0726dd4ec4e6a37d6ebb5e09cb5/src/libproxy/proxy.c#L8
