From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 10:55:01 +0000
Message-ID: <272353.rc1421727771@nixpkgs.nixlore.dev>
In-Reply-To: <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421727771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,82 @@
> [...]
>  
> -  patches = lib.optionals stdenv.isDarwin [
> -    # https://github.com/libproxy/libproxy/pull/189
> +  patches = [
>      (fetchpatch {
> -      url = "https://github.com/libproxy/libproxy/commit/4331b9db427ce2c25ff5eeb597bec4bc35ed1a0b.patch";
> -      sha256 = "sha256-uTh3rYVvEke1iWVHsT3Zj2H1F+gyLrffcmyt0JEKaCA=";
> +      url = "https://github.com/libproxy/libproxy/pull/261/commits/fe64d1f56b7695bbc8ccb31a34546bc289a4c44d.patch";

Do we still need this? Expecially, when it is linking to a closed PR.
