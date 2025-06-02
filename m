From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Mon, 02 Jun 2025 18:31:32 +0000
Message-ID: <413109.rc2121885477@nixpkgs.nixlore.dev>
In-Reply-To: <413109.patch.88360220fbf8@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.patch.88360220fbf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2121885477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ];
> +    gevent = [ gevent ];
> +    redis = [ redis ];
> +  };
> +
> +  nativeCheckInputs = [
> +    redis
> +    tox

```suggestion
    pytestCheckHook
```
