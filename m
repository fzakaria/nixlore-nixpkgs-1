From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.8.0 -> 0.9.1
Date: Sun, 17 Dec 2023 17:16:47 +0000
Message-ID: <274823.rc1429216011@nixpkgs.nixlore.dev>
In-Reply-To: <274823.patch.dbacc08f0a70@nixpkgs.nixlore.dev>
References: <274823@nixpkgs.nixlore.dev> <274823.patch.dbacc08f0a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274823#discussion_r1429216011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libomemo-c/package.nix b/pkgs/by-name/li/libomemo-c/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildsInputs = [ openssl ];
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +
> +  meta = with lib; {
> +    description = "Fork of libsignal-protocol-c adding support for OMEMO XEP-0384 0.5.0+";
> +    homepage = "https://github.com/dino/libomemo-c";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
