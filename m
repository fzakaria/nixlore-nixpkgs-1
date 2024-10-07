From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] p3x-onenote: 2023.4.117 -> 2024.10.110
Date: Mon, 07 Oct 2024 20:17:40 +0000
Message-ID: <346490.rc1790821472@nixpkgs.nixlore.dev>
In-Reply-To: <346490.patch.ca5de30f8b37@nixpkgs.nixlore.dev>
References: <346490@nixpkgs.nixlore.dev> <346490.patch.ca5de30f8b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346490#discussion_r1790821472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
> @@ -1,20 +1,30 @@
> [...]
> +    .${stdenv.hostPlatform.system};
>  
> -  sha256 = {
> -    aarch64-linux = "sha256-HFuxmMo0m4UOxEQVd32LGvbFsOS8jwCCCS6K/YJIIBE=";
> -    armv7l-linux = "sha256-JMgYvqkaRw5sfjbKybAkk28KT12+c19dMir2DUN7Ub0=";
> -    x86_64-linux = "sha256-hr/mPOrliP8Dej3DVE2+wYkb1J789WCkkY3xe9EcM44=";
> -  }.${stdenv.hostPlatform.system};
> +  sha256 =

```suggestion
  hash =
```
