From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-ls: init at 1.9.0
Date: Mon, 10 Mar 2025 12:42:17 +0000
Message-ID: <385105.rc1987210985@nixpkgs.nixlore.dev>
In-Reply-To: <385105.patch.061de180a770@nixpkgs.nixlore.dev>
References: <385105@nixpkgs.nixlore.dev> <385105.patch.061de180a770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385105#discussion_r1987210985
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-ls/package.nix b/pkgs/by-name/ku/kulala-ls/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "kulala-ls";
> +  version = "1.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mistweaverco";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
