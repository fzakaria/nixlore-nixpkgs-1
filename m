From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashrun2: init at 0.2.6
Date: Tue, 31 Dec 2024 11:56:39 +0000
Message-ID: <364952.rc1900077405@nixpkgs.nixlore.dev>
In-Reply-To: <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
References: <364952@nixpkgs.nixlore.dev> <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364952#discussion_r1900077405
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashrun2/package.nix b/pkgs/by-name/ba/bashrun2/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
> +  '';
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ dopplerian ];
> +    mainProgram = "bashrun2";
> +    homepage = "http://henning-liebenau.de/bashrun2/";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
See e.g. https://github.com/hbekel/bashrun2/blob/master/src/bashrun2#L10
