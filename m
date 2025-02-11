From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: init at 0-unstable-2023-05-20
Date: Tue, 11 Feb 2025 17:45:01 +0000
Message-ID: <380744.rc1951310818@nixpkgs.nixlore.dev>
In-Reply-To: <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev> <380744.patch.7dd4c4c29ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744#discussion_r1951310818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    Categories=Utility;Video;
> +    EOF
> +  '';
> +
> +  meta = {
> +    description = "GUI for Video4Linux adjustments of webcams";
> +    homepage = "https://github.com/azeam/camset";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
rather than `gpl3Plus` I assume
