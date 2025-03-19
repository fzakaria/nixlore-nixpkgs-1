From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: add useVariableFont option
Date: Wed, 19 Mar 2025 14:09:04 +0000
Message-ID: <391207.rc2003424849@nixpkgs.nixlore.dev>
In-Reply-To: <391207.patch.b96ad59034e8@nixpkgs.nixlore.dev>
References: <391207@nixpkgs.nixlore.dev> <391207.patch.b96ad59034e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391207#discussion_r2003424849
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenvNoCC,
>    fetchzip,
> +  useVariableFont ? true,

Defaulting to `true` will significantly change the default behavior of the package. IMHO it would be better to default to `false` for the time being.

```suggestion
  useVariableFont ? false,
```
