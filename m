From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayshot 1.3.0 -> 1.3.1
Date: Sat, 06 Apr 2024 11:20:42 +0000
Message-ID: <302017.rc1554569016@nixpkgs.nixlore.dev>
In-Reply-To: <302017.patch.31476f448651@nixpkgs.nixlore.dev>
References: <302017@nixpkgs.nixlore.dev> <302017.patch.31476f448651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302017#discussion_r1554569016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayshot/default.nix b/pkgs/tools/misc/wayshot/default.nix
> @@ -1,23 +1,28 @@
> [...]
> +  doCheck = false;
>  
>    meta = with lib; {
>      description = "A native, blazing-fast screenshot tool for wlroots based compositors such as sway and river";
>      homepage = "https://github.com/waycrate/wayshot";
>      license = licenses.bsd2;
> -    maintainers = [ maintainers.dit7ya ];
> +    maintainers = [ maintainers.dit7ya maintainers.id3v1669 ];

```suggestion
    maintainers = with maintainers; [ dit7ya id3v1669 ];
```
