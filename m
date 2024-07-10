From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Wed, 10 Jul 2024 10:29:23 +0000
Message-ID: <325971.rc1672027605@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1672027605
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, poetry-core
> +, textual
> +, typing-extensions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "textual-autocomplete";
> +  version = "bbacfa9"; # v3.0.0a9

```suggestion
  version = "3.0.0-unstable-2024-07-10";
```
rev = "bbacfa9"
