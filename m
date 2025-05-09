From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Fri, 09 May 2025 19:41:57 +0000
Message-ID: <397233.rc2082399342@nixpkgs.nixlore.dev>
In-Reply-To: <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev> <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#discussion_r2082399342
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-t952WH6zq7POVvdX3fI7kXXfPiaAXjfsvoqI/aq5Fn0=";
> +  };
> +
> +  buildAndTestSubdir = "vl-convert-python";
> +
> +  RUSTY_V8_ARCHIVE = librusty_v8;

```suggestion
  env.RUSTY_V8_ARCHIVE = librusty_v8;
```
