From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creek: init at 0.4.2
Date: Sun, 23 Mar 2025 01:34:20 +0000
Message-ID: <392212.rc2008988548@nixpkgs.nixlore.dev>
In-Reply-To: <392212.patch.6df1c4b376a3@nixpkgs.nixlore.dev>
References: <392212@nixpkgs.nixlore.dev> <392212.patch.6df1c4b376a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392212#discussion_r2008988548
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "creek";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "nmeum";
> +    repo = "creek";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
