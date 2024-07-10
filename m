From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Wed, 10 Jul 2024 15:25:40 +0000
Message-ID: <325625.rc1672512746@nixpkgs.nixlore.dev>
In-Reply-To: <325625@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1672512746
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = {
> +    description = "A more relaxed `pip freeze`";
> +    homepage = "https://github.com/rbanffy/pip-chill";
> +    changelog = "https://github.com/rbanffy/pip-chill/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    mainProgram = "pip-chill";
> +    platforms = lib.platforms.all;

```suggestion
```
We have already set `meta.platforms` in `buildPythonPackage`.
https://github.com/NixOS/nixpkgs/blob/1391bde057e38db080c795764c428e44f7b35af4/pkgs/development/interpreters/python/mk-python-derivation.nix#L336-L338
