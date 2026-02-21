From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 17:21:41 +0000
Message-ID: <376299.rc2836379486@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836379486
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -540,6 +540,162 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
> [...]
> +    ];
> +  };
> +}
> +```
> +
> +#### Additional Bun Commands and settings {#javascript-bun-extraCommands}
> +
> +If you require setting an additional Bun configuration setting (such as `--dry-run` or similar),

```suggestion
If you require changing a Bun configuration setting (such as `--dry-run` or similar),
```
