From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Thu, 09 Jan 2025 00:42:15 +0000
Message-ID: <369861.rc1908040756@nixpkgs.nixlore.dev>
In-Reply-To: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev> <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#discussion_r1908040756
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "protonhax";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jcnils";
> +    repo = "protonhax";
> +    rev = "922a7bbade5a93232b3152cc20a7d8422db09c31";

```suggestion
    tag = finalAttrs.version;
```

According to the diff (https://github.com/jcnils/protonhax/compare/1.0.5...922a7bbade5a93232b3152cc20a7d8422db09c31) only the readme has been changed since the latest release
