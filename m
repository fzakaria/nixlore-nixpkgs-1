From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awakened-poe-trade: init at 3.25.102
Date: Wed, 11 Sep 2024 21:12:48 +0000
Message-ID: <341252.rc1755632692@nixpkgs.nixlore.dev>
In-Reply-To: <341252.r2298682900@nixpkgs.nixlore.dev>
References: <341252@nixpkgs.nixlore.dev> <341252.r2298682900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341252#discussion_r1755632692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awakened-poe/package.nix b/pkgs/by-name/aw/awakened-poe/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/${pname} $out/share/applications

```suggestion
    mkdir -p $out/bin $out/share/awakened-poe $out/share/applications
```
#277994
