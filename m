From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Wed, 23 Jul 2025 19:22:47 +0000
Message-ID: <420955.rc2226446876@nixpkgs.nixlore.dev>
In-Reply-To: <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2226446876
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "atar";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-aMOovfJ9Srex/dBHz7hRMYmDkCbpXPOFHjU+VM/qqi8=";
> +  };
> +
> +  cargoHash = "sha256-6q+0YQeY38tVQdnJw3x80binLw4dLQNGNMX0PH/+KjA=";
> +
> +  nativeInstallCheckInputs = [ lib.versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
