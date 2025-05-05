From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Mon, 05 May 2025 21:16:54 +0000
Message-ID: <400178.rc2074213692@nixpkgs.nixlore.dev>
In-Reply-To: <400178.patch.c53f219b53e2@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev> <400178.patch.c53f219b53e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#discussion_r2074213692
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nightlight/package.nix b/pkgs/by-name/ni/nightlight/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nightlight";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "smudge";
> +    repo = "nightlight";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
