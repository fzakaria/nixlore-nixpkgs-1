From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Sat, 03 Feb 2024 19:11:02 +0000
Message-ID: <286125.rc1477114726@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1477114726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    jaxlib
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/wjakob/nanobind";
> +    changelog =
> +      "https://github.com/wjakob/nanobind/blob/${src.rev}/docs/changelog.rst";
> +    description = "tiny and efficient C++/Python bindings";

```suggestion
    description = "Tiny and efficient C++/Python bindings";
```
