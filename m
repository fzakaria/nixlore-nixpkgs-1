From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cano: 0-unstable-2024-31-3 -> 0.1.0-alpha
Date: Sun, 21 Apr 2024 17:26:52 +0000
Message-ID: <301955.rc1573862373@nixpkgs.nixlore.dev>
In-Reply-To: <301955.patch.6a8e27add392@nixpkgs.nixlore.dev>
References: <301955@nixpkgs.nixlore.dev> <301955.patch.6a8e27add392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301955#discussion_r1573862373
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cano/package.nix b/pkgs/by-name/ca/cano/package.nix
> @@ -6,12 +6,12 @@
> [...]
> +  version = "0.1.0-alpha";
>  
>    src = fetchFromGitHub {
>      owner = "CobbCoding1";
>      repo = "Cano";
> -    rev = "6b3488545b4180f20a7fa892fb0ee719e9298ddc";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-qFo0szZVGLUf7c7KdEIofcieWZqtM6kQE6D8afrZ+RU=";

Hash needs an update too.
