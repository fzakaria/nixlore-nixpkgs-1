From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliflux: init at 1.8.0
Date: Fri, 21 Mar 2025 01:46:09 +0000
Message-ID: <391697.rc2006714050@nixpkgs.nixlore.dev>
In-Reply-To: <391697.patch.b4eaaeeef8e8@nixpkgs.nixlore.dev>
References: <391697@nixpkgs.nixlore.dev> <391697.patch.b4eaaeeef8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391697#discussion_r2006714050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliflux/package.nix b/pkgs/by-name/cl/cliflux/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cliflux";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "spencerwi";
> +    repo = "cliflux";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
