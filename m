From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.libcst: move tests to passthru.tests
Date: Sun, 01 Sep 2024 13:15:31 +0000
Message-ID: <338508.rc1740103029@nixpkgs.nixlore.dev>
In-Reply-To: <338508.patch.0e0552e789bd@nixpkgs.nixlore.dev>
References: <338508@nixpkgs.nixlore.dev> <338508.patch.0e0552e789bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338508#discussion_r1740103029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesmith/default.nix b/pkgs/development/python-modules/hypothesmith/default.nix
> @@ -1,65 +1,52 @@
> [...]
> +  dependencies = [
>      hypothesis
>      lark
>      libcst
>    ];
>  
>    nativeCheckInputs = [
> +    black

We don't want to rely on linting tools like black.
