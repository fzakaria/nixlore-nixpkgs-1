From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj-magic: init at unstable-2020-09-20
Date: Wed, 15 May 2024 12:48:58 +0000
Message-ID: <306627.rc1601584753@nixpkgs.nixlore.dev>
In-Reply-To: <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev> <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627#discussion_r1601584753
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command line tool for manipulating Wavefront OBJ 3D meshes";
> +    homepage = "https://github.com/tapio/obj-magic";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ lorenz ];

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ lorenz ];
```
