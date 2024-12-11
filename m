From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesnap: init at 0.8.2
Date: Wed, 11 Dec 2024 16:07:29 +0000
Message-ID: <364266.rc1880481524@nixpkgs.nixlore.dev>
In-Reply-To: <364266.patch.362f987f977a@nixpkgs.nixlore.dev>
References: <364266@nixpkgs.nixlore.dev> <364266.patch.362f987f977a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364266#discussion_r1880481524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codesnap/package.nix b/pkgs/by-name/co/codesnap/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "codesnap";
> +  version = "0.8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mistricky";
> +    repo = "CodeSnap";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
Recently introduced and better.
