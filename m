From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Mon, 27 Nov 2023 00:14:02 +0000
Message-ID: <270121.rc1405516388@nixpkgs.nixlore.dev>
In-Reply-To: <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev> <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#discussion_r1405516388
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://github.com/spacedriveapp/spacedrive/releases/download/${version}/Spacedrive-linux-x86_64.AppImage";
> +    hash = "sha256-iBdW8iPuvztP0L5xLyVs7/K8yFe7kD7QwdTuKJLhB+c=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit name pname version src;

```suggestion
  inherit pname version src;
```
