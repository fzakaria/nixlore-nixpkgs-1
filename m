From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Tue, 15 Apr 2025 09:46:37 +0000
Message-ID: <398799.rc2044127826@nixpkgs.nixlore.dev>
In-Reply-To: <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.patch.aa31eb2b610e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2044127826
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cargo-ament-build";
> +  version = "0.1.9";
> +  src = fetchFromGitHub {
> +    owner = "Guelakais";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "cargo-ament-build";
```
Do not rely on the repo name matching the program's name
