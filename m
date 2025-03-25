From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ausweiskopie: init at 0.1.5
Date: Tue, 25 Mar 2025 17:41:17 +0000
Message-ID: <392493.rc2012616553@nixpkgs.nixlore.dev>
In-Reply-To: <392493.patch.cd731da800a4@nixpkgs.nixlore.dev>
References: <392493@nixpkgs.nixlore.dev> <392493.patch.cd731da800a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392493#discussion_r2012616553
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttkbootstrap/default.nix b/pkgs/development/python-modules/ttkbootstrap/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-aUqr30Tgz3ZLjLbNIt9yi6bqhXj+31heZoOLOZHYUiU=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
