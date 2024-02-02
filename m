From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38: remove
Date: Fri, 02 Feb 2024 14:56:50 +0000
Message-ID: <285779.rc1476165127@nixpkgs.nixlore.dev>
In-Reply-To: <285779.patch.14a12caecffd@nixpkgs.nixlore.dev>
References: <285779@nixpkgs.nixlore.dev> <285779.patch.14a12caecffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285779#discussion_r1476165127
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/13/default.nix b/pkgs/development/compilers/gcc-arm-embedded/13/default.nix
> @@ -42,16 +42,16 @@ stdenv.mkDerivation rec {
> [...]
>    postFixup = ''
>      mv $out/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-unwrapped
>      cat <<EOF > $out/bin/arm-none-eabi-gdb
>      #!${runtimeShell}
> -    export PYTHONPATH=${python38}/lib/python3.8
> -    export PYTHONHOME=${python38}/bin/python3.8
> +    export PYTHONPATH=${python39}/lib/python3.8
> +    export PYTHONHOME=${python39}/bin/python3.8

```suggestion
    export PYTHONPATH=${python39}/lib/python3.9
    export PYTHONHOME=${python39}/bin/python3.9
```
