From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Mon, 24 Mar 2025 01:47:15 +0000
Message-ID: <390356.rc2009348385@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r2009348385
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open source 3D universe visualization software for desktop and VR with support for more than a billion objects.";
> +    homepage = "https://gaiasky.space";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ reputable2772 ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  meta = {
    description = "Open source 3D universe visualization software for desktop and VR with support for more than a billion objects.";
    homepage = "https://gaiasky.space";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ reputable2772 ];
    platforms = [ "x86_64-linux" ];
  };
```
