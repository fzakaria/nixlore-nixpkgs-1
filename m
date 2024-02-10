From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl_json: init at 0.14
Date: Sat, 10 Feb 2024 13:31:01 +0000
Message-ID: <266231.rc1485110420@nixpkgs.nixlore.dev>
In-Reply-To: <266231.patch.a748f5ceee4c@nixpkgs.nixlore.dev>
References: <266231@nixpkgs.nixlore.dev> <266231.patch.a748f5ceee4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266231#discussion_r1485110420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rl_json/package.nix b/pkgs/by-name/rl/rl_json/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    license = lib.licenses.tcltk;
> +    longDescription = ''
> +      Extends Tcl with a json value type and a command to manipulate json values
> +      directly. Similar in spirit to how the dict command manipulates dictionary
> +      values, and comparable in speed.
> +    '';
> +    maintainers = with lib.maintainers; [ fgaz ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = tcl.platforms.all;
```
it probably more correct
