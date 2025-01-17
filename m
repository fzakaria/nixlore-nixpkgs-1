From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort-cli: init at 2.0.2
Date: Fri, 17 Jan 2025 21:07:54 +0000
Message-ID: <374206.rc1920761087@nixpkgs.nixlore.dev>
In-Reply-To: <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev> <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206#discussion_r1920761087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "json-sort-cli";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "tillig";
> +    repo = "json-sort-cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
