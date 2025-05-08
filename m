From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: add macOS app bundle
Date: Thu, 08 May 2025 13:35:40 +0000
Message-ID: <404866.rc2079735216@nixpkgs.nixlore.dev>
In-Reply-To: <404866.rc2079731525@nixpkgs.nixlore.dev>
References: <404866@nixpkgs.nixlore.dev> <404866.rc2079731525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404866#discussion_r2079735216
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
> @@ -52,13 +54,18 @@ buildPythonApplication rec {
> [...]
> +    [
> +      glibcLocales
> +      python3Packages.unittestCheckHook
> +      python3Packages.jsonschema
> +      python3Packages.mock
> +      python3Packages.lxml
> +    ]
> +    # TODO: use JHBuild to build the Gramps' bundle

I could only find the JHBuild files but no instructions on how to use them:

https://github.com/gramps-project/gramps/blob/master/mac/gramps.modules
