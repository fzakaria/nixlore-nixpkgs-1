From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: add option enableDiscardBuiltinOptions
Date: Tue, 05 Mar 2024 15:03:24 +0000
Message-ID: <293494.rc1512982797@nixpkgs.nixlore.dev>
In-Reply-To: <293494.patch.324a535dde4b@nixpkgs.nixlore.dev>
References: <293494@nixpkgs.nixlore.dev> <293494.patch.324a535dde4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293494#discussion_r1512982797
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -28,6 +28,8 @@
>  , variablelistId ? "configuration-variable-list"
>    # String to prefix to the option XML/HTML id attributes.
>  , optionIdPrefix ? "opt-"
> +# Discard builtin module system options like `_module.args` from the generated documentation.

The usage of the term `builtin` could be associated with `builtins` which is not what you mean.
```suggestion
/** Dont include internal options prefixed with `_` e.g. `_module.args` into the generated documentation. */
```
