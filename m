From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: fix cross compilation
Date: Sat, 23 Dec 2023 15:37:58 +0000
Message-ID: <276038.rc1435633924@nixpkgs.nixlore.dev>
In-Reply-To: <276038.patch.898c9a7ce6a9@nixpkgs.nixlore.dev>
References: <276038@nixpkgs.nixlore.dev> <276038.patch.898c9a7ce6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276038#discussion_r1435633924
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
> @@ -47,10 +50,22 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [
> +    autoreconfHook
>      pkg-config
> +    protobuf
> +    protobufc
>    ] ++ lib.optionals withPython [
>      python3

```suggestion
```

This is redundant.
