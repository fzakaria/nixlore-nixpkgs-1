From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: replace all chroot occurences with generic names
Date: Sun, 28 Jul 2024 20:24:51 +0000
Message-ID: <330478.rc1694318559@nixpkgs.nixlore.dev>
In-Reply-To: <330478.patch.cd11c4bba3b1@nixpkgs.nixlore.dev>
References: <330478@nixpkgs.nixlore.dev> <330478.patch.cd11c4bba3b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330478#discussion_r1694318559
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -123,8 +123,8 @@ let
>      ${profile}
>    '';
>  
> -  # Compose /etc for the chroot environment
> -  etcPkg = runCommandLocal "${name}-chrootenv-etc" { } ''
> +  # Compose /etc for the fhs nvironment

```suggestion
  # Compose /etc for the fhs environment
```
