From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Wed, 27 Nov 2024 21:47:21 +0000
Message-ID: <359673.rc1861276658@nixpkgs.nixlore.dev>
In-Reply-To: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1861276658
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      mv /build/ti/ti-cgt-c2000_${version}/* $out/
> +      rm -rf $out/install
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "C2000-CGT - C28x/CLA code generation tools (CGT) - compiler";

```suggestion
      description = "C28x/CLA code generation tools";
```
