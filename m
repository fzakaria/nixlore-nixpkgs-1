From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: init at 0.55.1
Date: Fri, 14 Jun 2024 21:07:58 +0000
Message-ID: <318906.rc1640356712@nixpkgs.nixlore.dev>
In-Reply-To: <318906.patch.9a6992a7d738@nixpkgs.nixlore.dev>
References: <318906@nixpkgs.nixlore.dev> <318906.patch.9a6992a7d738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318906#discussion_r1640356712
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unzip -q $src
> +    runHook postUnpack
> +  '';

```suggestion
  sourceRoot = ".";
```
