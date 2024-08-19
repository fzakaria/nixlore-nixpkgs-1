From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autojinja: init at 1.14.1
Date: Mon, 19 Aug 2024 15:56:56 +0000
Message-ID: <335811.rc1722020779@nixpkgs.nixlore.dev>
In-Reply-To: <335811.patch.aa83e8ec4a5f@nixpkgs.nixlore.dev>
References: <335811@nixpkgs.nixlore.dev> <335811.patch.aa83e8ec4a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335811#discussion_r1722020779
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autojinja/default.nix b/pkgs/development/python-modules/autojinja/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    jinja2
> +    tox
> +    twine
> +  ];
> +
> +  disabledTests = [
> +    "test_main"
> +    "test_path"

Can you add a comment explaining why those tests have been disabled?
```suggestion
    "test_main"
    "test_path"
```
