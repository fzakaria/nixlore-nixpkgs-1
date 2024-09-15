From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.groq: init at 0.11.0
Date: Sun, 15 Sep 2024 12:52:43 +0000
Message-ID: <341587.rc1760041528@nixpkgs.nixlore.dev>
In-Reply-To: <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev> <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587#discussion_r1760041528
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  build-system = [
> +    hatch-fancy-pypi-readme
> +    hatchling
> +  ];
> +
> +  dependencies = [
> +    anyio
> +    cached-property

```suggestion
```
We don't have such an old python interpreter.
https://github.com/groq/groq-python/blob/8cbcbae7d8b2947587f16d0bad9bd8ef8c54c166/pyproject.toml#L17
