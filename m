From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Tue, 26 Nov 2024 17:54:28 +0000
Message-ID: <337116.rc1859010263@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1859010263
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "outfly";
> +  version = "0.14.0";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "outfly";
> +    repo = "outfly";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
