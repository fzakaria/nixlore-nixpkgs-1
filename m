From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: init at 0.4.0-unstable-2025-04-22
Date: Sat, 26 Apr 2025 02:14:28 +0000
Message-ID: <401856.rc2061116015@nixpkgs.nixlore.dev>
In-Reply-To: <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
References: <401856@nixpkgs.nixlore.dev> <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401856#discussion_r2061116015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  };
> +
> +  frontend = buildNpmPackage {
> +    name = "${finalAttrs.pname}_${finalAttrs.version}-frontend";
> +    src = "${finalAttrs.src}/web";
> +    inherit (finalAttrs) version;
> +
> +    npmBuildScript = "build";

```suggestion
```

https://github.com/NixOS/nixpkgs/blob/2db4ff7a1ce15a51e828d66a22b495aca0b7f5d5/pkgs/build-support/node/build-npm-package/default.nix#L38-L39
