From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discum: init at 1.4.1
Date: Wed, 31 Jul 2024 12:47:30 +0000
Message-ID: <330881.rc1698451352@nixpkgs.nixlore.dev>
In-Reply-To: <330881.patch.4034dbe6064a@nixpkgs.nixlore.dev>
References: <330881@nixpkgs.nixlore.dev> <330881.patch.4034dbe6064a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330881#discussion_r1698451352
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discum/default.nix b/pkgs/development/python-modules/discum/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Discord API Wrapper for Userbots/Selfbots written in Python";
> +    homepage = "https://pypi.org/project/discum/";
> +    changelog = "https://github.com/Merubokkusu/Discord-S.C.U.M/blob/v${version}/changelog.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jokatzke ];
> +  };

- https://github.com/NixOS/nixpkgs/issues/208242

```suggestion
  meta = {
    description = "A Discord API Wrapper for Userbots/Selfbots written in Python";
    homepage = "https://pypi.org/project/discum/";
    changelog = "https://github.com/Merubokkusu/Discord-S.C.U.M/blob/v${version}/changelog.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jokatzke ];
  };
```
