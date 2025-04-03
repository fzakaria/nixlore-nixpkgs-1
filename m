From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: add missing libxshmfence in appimage
Date: Thu, 03 Apr 2025 19:30:29 +0000
Message-ID: <395784.rc2027616810@nixpkgs.nixlore.dev>
In-Reply-To: <395784.patch.67c1dfe101d3@nixpkgs.nixlore.dev>
References: <395784@nixpkgs.nixlore.dev> <395784.patch.67c1dfe101d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395784#discussion_r2027616810
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
> @@ -20,6 +20,8 @@ in
>  appimageTools.wrapType2 {
>    inherit pname version src;
>  
> +  extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];

```suggestion
  extraPkgs = [ xorg.libxshmfence ];
```
