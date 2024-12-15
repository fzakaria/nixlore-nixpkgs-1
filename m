From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Sun, 15 Dec 2024 19:28:32 +0000
Message-ID: <359673.rc1885818613@nixpkgs.nixlore.dev>
In-Reply-To: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1885818613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    description = "C28x/CLA code generation tools (CGT) - compiler";
> +    longDescription = ''
> +      The TI C28x code generation tools (C2000-CGT) facilitate the development of applications
> +      for TI C28x microcontroller platforms. The platforms include the Concerto (F28M3xx),
> +      Piccolo (280xx), Delfino floating-point (283xx), and C28x fixed-point (2823x/280x/281x) device families.
> +    '';
> +    homepage = "https://ti.org";
> +    changelog = "https://software-dl.ti.com/codegen/esd/cgt_public_sw/C2000/${finalAttrs.version}/README.html";

Something is wrong with that homepage, I think.

```suggestion
    homepage = "https://www.ti.com/tool/C2000-CGT";
    changelog = "https://software-dl.ti.com/codegen/esd/cgt_public_sw/C2000/${finalAttrs.version}/README.html";
```

This seems better.
