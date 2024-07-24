From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-scratch: init at 0.2.1
Date: Wed, 24 Jul 2024 23:14:12 +0000
Message-ID: <328416.rc1690567606@nixpkgs.nixlore.dev>
In-Reply-To: <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev> <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416#discussion_r1690567606
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-scratch/package.nix b/pkgs/by-name/sw/sway-scratch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage {
> +  pname = "sway-scratch";
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "aokellermann";
> +    repo = "sway-scratch";
> +    rev = "87df238d13dc15ba5733962c55e363766888724e";

```suggestion
    rev = "refs/tags/v${version}";
```

please make sure to recompute the hash as well
