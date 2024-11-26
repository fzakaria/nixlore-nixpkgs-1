From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:25:26 +0000
Message-ID: <341598.rc1859048024@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859048024
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "crab-hole";
> +  version = "0.1.9-unstable-2024-09-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "LuckyTurtleDev";
> +    repo = pname;

Antipattern
```suggestion
    repo = "crab-hole";
```
