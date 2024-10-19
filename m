From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.enocean: remove enum-compat
Date: Sat, 19 Oct 2024 14:58:14 +0000
Message-ID: <349763.rc1807375408@nixpkgs.nixlore.dev>
In-Reply-To: <349763.patch.aa64cd2505cd@nixpkgs.nixlore.dev>
References: <349763@nixpkgs.nixlore.dev> <349763.patch.aa64cd2505cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349763#discussion_r1807375408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
> @@ -1,28 +1,33 @@
> [...]
>      rev = "refs/tags/${version}";
>      hash = "sha256-S62YvRP1bvEzzzMd/jMjIdHAZsUImF9EQhsrPPzebDE=";
>    };
>  
> +  pythonRemoveDeps = [ "enum-compat" ];
> +
>    patches = [
> +    # Replace nose with pytest, https://github.com/kipe/enocean/pull/143

Why are you repeating the patch name?
