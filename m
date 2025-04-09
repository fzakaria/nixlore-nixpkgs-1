From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dartsim: init at 6.15.0
Date: Wed, 09 Apr 2025 08:27:18 +0000
Message-ID: <375590.rc2034778800@nixpkgs.nixlore.dev>
In-Reply-To: <375590.patch.9a432c9ae7fd@nixpkgs.nixlore.dev>
References: <375590@nixpkgs.nixlore.dev> <375590.patch.9a432c9ae7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375590#discussion_r2034778800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    (lib.cmakeBool "DART_USE_SYSTEM_GOOGLEBENCHMARK" true)
> +    (lib.cmakeBool "DART_USE_SYSTEM_GOOGLETEST" true)
> +  ];
> +
> +  meta = {
> +    description = "DART: Dynamic Animation and Robotics Toolkit";
> +    homepage = "https://github.com/dartsim/dart";
> +    changelog = "https://github.com/dartsim/dart/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/dartsim/dart/blob/v${finalAttrs.version}/CHANGELOG.md";
```
