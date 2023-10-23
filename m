From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 23:24:21 +0000
Message-ID: <263010.rc1369369419@nixpkgs.nixlore.dev>
In-Reply-To: <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1369369419
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = with python311.pkgs; [ poetry-core ];
> +
> +  meta = with lib; {
> +    description = "An hyperland plugin system";
> +    homepage = "https://github.com/hyprland-community/pyprland";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ iliayar ];

```suggestion
    maintainers = with maintainers; [ iliayar ];
    mainProgram = "pypr";
```

`meta.mainProgram` should be set when there is a main binary
