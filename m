From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gitlint-core: init at 0.19.1; gitlint: use python3Packages.gitlint-core
Date: Sat, 12 Dec 2026 14:57:16 +0000
Message-ID: <601346.rc4899007613@nixpkgs.nixlore.dev>
In-Reply-To: <601346.patch.39069babfddb@nixpkgs.nixlore.dev>
References: <601346@nixpkgs.nixlore.dev> <601346.patch.39069babfddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601346#discussion_r4899007613
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gitlint-core/default.nix b/pkgs/development/python-modules/gitlint-core/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Linting for your git commit messages";
> +    homepage = "https://jorisroovers.com/gitlint/";
> +    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/${finalAttrs.src.tag}";
```
