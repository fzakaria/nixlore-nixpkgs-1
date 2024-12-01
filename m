From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedar: init at 4.2.2
Date: Sun, 01 Dec 2024 03:05:20 +0000
Message-ID: <360328.rc1864714996@nixpkgs.nixlore.dev>
In-Reply-To: <360328.patch.4907ac1bfd69@nixpkgs.nixlore.dev>
References: <360328@nixpkgs.nixlore.dev> <360328.patch.4907ac1bfd69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360328#discussion_r1864714996
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cedar/package.nix b/pkgs/by-name/ce/cedar/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cedar";
> +  version = "4.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cedar-policy";
> +    repo = "cedar";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
Nitpick
