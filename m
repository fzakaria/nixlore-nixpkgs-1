From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Mon, 08 Apr 2024 07:10:51 +0000
Message-ID: <302495.rc1555325911@nixpkgs.nixlore.dev>
In-Reply-To: <302495.r1985606150@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.r1985606150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1555325911
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sss/default.nix b/pkgs/tools/misc/sss/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  lib,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "sss";
> +  version = "0.1.8";
> +  src = fetchFromGitHub {
> +    owner = "SergioRibera";
> +    repo = pname;

```suggestion
    repo = "sss";
```
