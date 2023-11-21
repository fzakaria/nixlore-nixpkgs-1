From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: autolabel jupyter stuff
Date: Tue, 21 Nov 2023 23:28:05 +0000
Message-ID: <269076.rc1401330144@nixpkgs.nixlore.dev>
In-Reply-To: <269076.patch.3316d3052b2c@nixpkgs.nixlore.dev>
References: <269076@nixpkgs.nixlore.dev> <269076.patch.3316d3052b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269076#discussion_r1401330144
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -65,6 +65,12 @@
>    - pkgs/top-level/haskell-packages.nix
>    - pkgs/top-level/release-haskell.nix
>  
> +"6.topic: jupyter":
> +  - pkgs/development/python-modules/jupyter*/**/*
> +  - pkgs/development/python-modules/mkdocs-jupyter/*
> +  - pkgs/applications/editors/jupyter*/**/*

I'd just separate this line 71 into two lines for clarity:

```yaml
- pkgs/applications/editors/jupyter-kernels/**/*
- pkgs/applications/editors/jupyter/**/*
```
