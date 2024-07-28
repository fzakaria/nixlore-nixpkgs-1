From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj-magic: init at unstable-2020-09-20
Date: Sun, 28 Jul 2024 20:33:04 +0000
Message-ID: <306627.rc1694319803@nixpkgs.nixlore.dev>
In-Reply-To: <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev> <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627#discussion_r1694319803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -D obj-magic $out/bin/obj-magic
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A command line tool for manipulating Wavefront OBJ 3D meshes";

```suggestion
    description = "Command line tool for manipulating Wavefront OBJ 3D meshes";
```
