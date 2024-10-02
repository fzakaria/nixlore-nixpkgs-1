From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: add libGL to the FHS environment
Date: Wed, 02 Oct 2024 14:16:47 +0000
Message-ID: <345885.rc1784615364@nixpkgs.nixlore.dev>
In-Reply-To: <345885.patch.0fc7b445df41@nixpkgs.nixlore.dev>
References: <345885@nixpkgs.nixlore.dev> <345885.patch.0fc7b445df41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345885#discussion_r1784615364
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
> @@ -43,7 +43,7 @@ buildFHSEnv {
>  
>    targetPkgs = pkgs: with pkgs; with xorg; [
>      libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
> -    libXxf86vm libxcb xkeyboardconfig
> +    libXxf86vm libglvnd libxcb xkeyboardconfig

```suggestion
    libXxf86vm libGL libxcb xkeyboardconfig
```
