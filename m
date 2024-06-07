From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Fri, 07 Jun 2024 21:00:34 +0000
Message-ID: <316309.rc1631681847@nixpkgs.nixlore.dev>
In-Reply-To: <316309.patch.bd36b3a05a1a@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.patch.bd36b3a05a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1631681847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    cp -a $releaseDir/devimint $devimint/bin/
> +  '';
> +
> +  FEDIMINT_BUILD_FORCE_GIT_HASH = gitRev;
> +
> +  PROTOC = "${protobuf}/bin/protoc";
> +  PROTOC_INCLUDE = "${protobuf}/include";
> +  OPENSSL_DIR = "${openssl.dev}";

```suggestion
  OPENSSL_DIR = openssl.dev;
```
