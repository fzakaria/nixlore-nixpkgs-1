From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Wed, 07 Aug 2024 05:08:40 +0000
Message-ID: <332726.rc1706388033@nixpkgs.nixlore.dev>
In-Reply-To: <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706388033
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "x_transformers" ];
> +
> +  meta = {
> +    description = "X-Transformers - Pytorch";
> +    longDescription = ''
> +      A simple but complete full-attention transformer with a set of promising experimental features from various papers
> +    '';
> +    homepage = "https://pypi.org/project/x-transformers/";

```suggestion
    homepage = "https://github.com/lucidrains/x-transformers";
```
That page doesn't provide any information.
