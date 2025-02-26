From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 26 Feb 2025 15:24:26 +0000
Message-ID: <382902.rc1971814283@nixpkgs.nixlore.dev>
In-Reply-To: <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev> <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#discussion_r1971814283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "age-plugin-se";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "remko";
> +    repo = "age-plugin-se";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
