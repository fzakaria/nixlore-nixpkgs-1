From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python packages updates
Date: Sun, 31 Mar 2024 05:09:53 +0000
Message-ID: <298486.rc1545545989@nixpkgs.nixlore.dev>
In-Reply-To: <298486.patch.d22ba96a2501@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev> <298486.patch.d22ba96a2501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486#discussion_r1545545989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "jsonpath-python";
> +    rev = "aead1e4db9890f12fc029ca57b9732aa16c62915";
> +    hash = "sha256-q1wjtW1USn88ISYDTnT6DA57WmZeUP25U2zrR8B/Rfk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

```suggestion
```
not needed
