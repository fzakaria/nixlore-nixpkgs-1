From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.groq: init at 0.11.0
Date: Sun, 15 Sep 2024 12:55:42 +0000
Message-ID: <341587.rc1760042094@nixpkgs.nixlore.dev>
In-Reply-To: <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev> <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587#discussion_r1760042094
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [
> +    "groq"
> +  ];
> +
> +  meta = {
> +    description = "The official Python library for the groq API";
> +    homepage = "https://pypi.org/project/groq/";
> +    license = lib.licenses.asl20;

```suggestion
    changelog = "https://github.com/groq/groq-python/blob/v${version}/CHANGELOG.md";
    license = lib.licenses.asl20;
```
Adding `meta.changelog` is useful for future updates.
