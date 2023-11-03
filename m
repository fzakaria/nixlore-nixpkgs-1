From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Fri, 03 Nov 2023 16:03:10 +0000
Message-ID: <265024.rc1381924530@nixpkgs.nixlore.dev>
In-Reply-To: <265024.rc1381921781@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.rc1381921781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1381924530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
> @@ -56,8 +56,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Python bindings for the Delta Chat Core library";
>      homepage = "https://github.com/deltachat/deltachat-core-rust/tree/master/python";
> -  };
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ dotlambda srapenne ];
> +    platforms = lib.platforms.unix;
> +};

Anyway, it's not okay to make this change in a completely unrelated commit.
