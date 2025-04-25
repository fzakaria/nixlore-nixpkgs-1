From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tact: init at 1.6.7
Date: Fri, 25 Apr 2025 21:58:29 +0000
Message-ID: <401419.rc2060943637@nixpkgs.nixlore.dev>
In-Reply-To: <401419.patch.c98ce2985f07@nixpkgs.nixlore.dev>
References: <401419@nixpkgs.nixlore.dev> <401419.patch.c98ce2985f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401419#discussion_r2060943637
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tact/package.nix b/pkgs/by-name/ta/tact/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    yarnBuildHook
> +    yarnInstallHook
> +    nodejs
> +  ];
> +
> +  meta = {
> +    description = "Tact compiler for TON blockchain";
> +    changelog = "https://github.com/tact-lang/tact/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/tact-lang/tact/releases/tag/v${finalAttrs.version}";
    downloadPage = "https://github.com/tact-lang/tact";
```
