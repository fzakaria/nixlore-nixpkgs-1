From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: init at 0.4.0-unstable-2025-04-22
Date: Fri, 25 Apr 2025 21:23:02 +0000
Message-ID: <401856.rc2060897774@nixpkgs.nixlore.dev>
In-Reply-To: <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
References: <401856@nixpkgs.nixlore.dev> <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401856#discussion_r2060897774
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cp $GOPATH/bin/gomuks $out/bin/gomuks-web;
> +  '';
> +
> +  meta = {
> +    mainProgram = "gomuks-web";
> +    description = "Matrix client written in Go";
> +    homepage = "https://github.com/tulir/gomuks";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.agpl3Only;
```
