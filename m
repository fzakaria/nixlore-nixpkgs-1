From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Sat, 03 May 2025 02:58:47 +0000
Message-ID: <403381.rc2072297300@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2072297300
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp ${./package-lock.json} ./package-lock.json
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Secure, distributed append-only log";
> +    homepage = "https://github.com/holepunchto/hypercore.git";

```suggestion
    homepage = "https://github.com/holepunchto/hypercore";
```
