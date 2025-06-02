From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Mon, 02 Jun 2025 18:31:59 +0000
Message-ID: <413109.rc2121886841@nixpkgs.nixlore.dev>
In-Reply-To: <413109.patch.22134f248468@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.patch.22134f248468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2121886841
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitdecode/default.nix b/pkgs/development/python-modules/fitdecode/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "fitdecode" ];
> +
> +  meta = {
> +    description = "A FIT file parsing and decoding library written in Python3 ";

```suggestion
    description = "FIT file parsing and decoding library written in Python3";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
