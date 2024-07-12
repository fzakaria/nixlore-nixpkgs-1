From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 12 Jul 2024 06:17:55 +0000
Message-ID: <325971.rc1675371367@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1675371367
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    textual
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "textual_autocomplete" ];
> +

Could you enable tests with `pytestCheckHook`?

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
