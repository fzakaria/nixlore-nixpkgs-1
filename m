From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 20:56:47 +0000
Message-ID: <375328.rc1949877672@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1949877672
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "XR shell which runs a linux ISO in WebXR";
> +    license = licenses.gpl3Plus;
> +    homepage = "https://xrsh.isvery.ninja";
> +    maintainers = with maintainers; [ coderofsalvation ];
> +    platforms = lib.platforms.all;
> +  };

https://github.com/NixOS/nixpkgs/issues/371862

```suggestion
  meta = {
    description = "XR shell which runs a linux ISO in WebXR";
    license = lib.licenses.gpl3Plus;
    homepage = "https://xrsh.isvery.ninja";
    maintainers = with lib.maintainers; [ coderofsalvation ];
    platforms = lib.platforms.all;
  };
```
