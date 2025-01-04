From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Sat, 04 Jan 2025 17:24:20 +0000
Message-ID: <323686.rc1903128887@nixpkgs.nixlore.dev>
In-Reply-To: <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1903128887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "stc";
> +  version = "4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "stclib";
> +    repo = "STC";
> +    rev = "refs/tags/v${finalAttrs.version}";

New style:

```suggestion
    tag = "v${finalAttrs.version}";
```
