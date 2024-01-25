From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objection init at 1.11.0
Date: Thu, 25 Jan 2024 19:17:35 +0000
Message-ID: <283590.rc1466818327@nixpkgs.nixlore.dev>
In-Reply-To: <283590.rc1466493167@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev> <283590.rc1466493167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590#discussion_r1466818327
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pygments
> +    setuptools
> +
> +    frida-tools
> +    litecli
> +  ];
> +
> +  # i can't figure out how to fix tests

I added running tests, but most of them fail, I don't know why, there's a pretty big log...

```nix
 nativeCheckInputs = [
    unittestCheckHook
  ];
  
 preCheck = ''
    export HOME=$TMPDIR
  '';
```
