From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 03 Feb 2026 10:42:48 +0000
Message-ID: <378105.rc2758432613@nixpkgs.nixlore.dev>
In-Reply-To: <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r2758432613
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "--skip=cli::cli::tests::relaxed_shadowing_run_test"
> +    "--skip=cli::cli::tests::relaxed_struct_shadowing_run_test"
> +  ];
> +
> +  meta = {
> +    description = "Functional, statically-typed programming language built for writing private applications";
> +    homepage = "https://github.com/ProvableHQ/leo";
> +    changelog = "https://github.com/ProvableHQ/leo/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ProvableHQ/leo/releases/tag/v${finalAttrs.version}";
```
