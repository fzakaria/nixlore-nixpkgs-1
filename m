From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rush: init module
Date: Sat, 19 Apr 2025 14:33:34 +0000
Message-ID: <398463.rc2051494545@nixpkgs.nixlore.dev>
In-Reply-To: <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
References: <398463@nixpkgs.nixlore.dev> <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398463#discussion_r2051494545
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rush.nix b/nixos/tests/rush.nix
> @@ -0,0 +1,95 @@
> +{
> +  system ? builtins.currentSystem,
> +  pkgs ? import ../.. {
> +    inherit system;
> +    config = { };
> +  },
> +  ...
> +}:

Not sure what those defaults are for, this works, too:

```suggestion
{
  pkgs,
  ...
}:
```
