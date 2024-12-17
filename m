From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 17 Dec 2024 22:48:40 +0000
Message-ID: <356705.rc1889338451@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1889338451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "curated-tokenizers";
> +  version = "0.0.9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "explosion";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    repo = "curated-tokenizers";
    tag = "v${version}";
```
