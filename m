From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] age-plugin-xwing: init at 0.2.0
Date: Tue, 10 Jun 2025 17:58:17 +0000
Message-ID: <380587.rc2138487451@nixpkgs.nixlore.dev>
In-Reply-To: <380587@nixpkgs.nixlore.dev>
References: <380587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380587#discussion_r2138487451
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "age-plugin-xwing";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rixxc";
> +    repo = pname;

```suggestion
    repo = "age-plugin-xwing";
```
