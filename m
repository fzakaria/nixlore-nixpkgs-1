From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Tue, 24 Jun 2025 10:59:28 +0000
Message-ID: <419421.rc2163647627@nixpkgs.nixlore.dev>
In-Reply-To: <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2163647627
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    (lib.strings.cmakeBool "ISLE_DEBUG" imguiDebug)
> +    (lib.strings.cmakeFeature "ISLE_EMSCRIPTEN_HOST" emscriptenHost)
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "A portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";

```suggestion
    description = "Portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";
```
