From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Sat, 14 Jun 2025 22:29:43 +0000
Message-ID: <397233.rc2147365903@nixpkgs.nixlore.dev>
In-Reply-To: <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev> <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#discussion_r2147365903
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-t952WH6zq7POVvdX3fI7kXXfPiaAXjfsvoqI/aq5Fn0=";
> +  };
> +
> +  buildAndTestSubdir = "vl-convert-python";
> +
> +  env.RUSTY_V8_ARCHIVE = librusty_v8;

```suggestion
    env.RUSTY_V8_ARCHIVE = deno.RUSTY_V8_ARCHIVE;
```

is it possible to use rusty_v8 from deno ? i see there are already few copiles of rusty_v8 in nixpkgs, i wonder if it can be avoided
