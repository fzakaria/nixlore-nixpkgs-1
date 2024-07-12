From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 12 Jul 2024 21:56:31 +0000
Message-ID: <325971.rc1676495231@nixpkgs.nixlore.dev>
In-Reply-To: <325971.rc1675371367@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.rc1675371367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1676495231
X-GitHub-Login: taha-yassine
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

Neither `textual-autocomplete` nor `posting` have tests implemented. Pytest returns an error when no test is present and this breaks the build process.
See: https://github.com/darrenburns/textual-autocomplete/tree/version-two/tests
