From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Sun, 23 Mar 2025 03:15:10 +0000
Message-ID: <369915.rc2008999998@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2008999998
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "polymc-unwrapped";
> +  version = "7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PolyMC";
> +    repo = "PolyMC";
> +    rev = "refs/tags/${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
