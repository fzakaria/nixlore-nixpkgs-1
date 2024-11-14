From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.nmslib: init at 2.1.2
Date: Thu, 14 Nov 2024 16:46:26 +0000
Message-ID: <281222.rc1842572790@nixpkgs.nixlore.dev>
In-Reply-To: <281222.patch.aa31894e5628@nixpkgs.nixlore.dev>
References: <281222@nixpkgs.nixlore.dev> <281222.patch.aa31894e5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281222#discussion_r1842572790
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmslib/default.nix b/pkgs/development/python-modules/nmslib/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nmslib/nmslib";
> +    license = licenses.asl20;
> +    description = ''
> +      an efficient cross-platform similarity search library
> +      and a toolkit for evaluation of similarity search methods
> +    '';

```suggestion
    description = "Cross-platform similarity search library";
```
