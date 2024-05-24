From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:26:25 +0000
Message-ID: <314248.rc1613250343@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613250343
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    rev = "d44c83d4bfd947fb4369e6b0c2e6111e2f9bfaba";
> +    hash = "sha256-5iU44qQyYQ0e8qLsLUclrkzch6kvhbxkF/f2SrxNTHU=";
> +  };
> +
> +  nativeBuildInputs = [ ruby ];
> +
> +  preConfigure =
> +    if (builtins.length dictionaries == 0) then

```suggestion
    if dictionaries == [] then
```
