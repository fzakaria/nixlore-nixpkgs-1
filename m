From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: init at 0.1.16
Date: Tue, 02 Jan 2024 09:07:01 +0000
Message-ID: <272440.rc1439258171@nixpkgs.nixlore.dev>
In-Reply-To: <272440.patch.d8062309ce63@nixpkgs.nixlore.dev>
References: <272440@nixpkgs.nixlore.dev> <272440.patch.d8062309ce63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272440#discussion_r1439258171
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flake-checker/package.nix b/pkgs/by-name/fl/flake-checker/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "flake-checker";
> +  version = "0.1.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "DeterminateSystems";
> +    repo = pname;

```suggestion
    repo = "flake-checker";
```
allow to overwrite pname.
