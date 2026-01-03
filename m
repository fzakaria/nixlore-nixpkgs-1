From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 03:21:46 +0000
Message-ID: <391574.rc2658681859@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658681859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -19,17 +21,22 @@
> [...]
> +    owner = "kmscon";
>      repo = "kmscon";
> -    rev = "a81941f4464e6f9cee75bfb8a1db88c253ede33d";
> -    sha256 = "sha256-l7Prt7CsYi4VCnp9xktvqqNT+4djSdO2GvP1JdxhNSI=";
> +    rev = "147e936e9411fc5960eefbd5a4f0d260a445e369";
> +    hash = "sha256-EzJvknCTqImDlHvhuVMjG+Q19XcrYdART4lJsntquTo=";
> +
> +    # tag = "v${finalAttrs.version}";

```suggestion
```
