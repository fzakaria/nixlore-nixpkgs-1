From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 06:10:47 +0000
Message-ID: <310343.rc1597365430@nixpkgs.nixlore.dev>
In-Reply-To: <310343.r2051088196@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.r2051088196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597365430
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/gotools/default.nix b/pkgs/tools/security/ghidra/extensions/gotools/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildGhidraExtension rec {
> +  pname = "gotools";
> +  version = "unstable-2021-04-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "felberj";
> +    repo = pname;

"pname" may change so it's better to specify repo name concretely.
```suggestion
    repo = "gotools";
```
