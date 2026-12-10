From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 21:00:48 +0000
Message-ID: <600199.rc4879153170@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879153170
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210048.nLXliLpcTG4EGTFzmNZdT3F0b9dxhwUTawqkS20ZOac@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pythonRemoveDeps = [
> +    "py"
> +    "pytest"
> +    "pytest-benchmark"
> +    "pytest-cov"
> +    "pytest-xdist"
> +  ];
> +  nativeCheckInputs = [

```suggestion
  ];
  
  nativeCheckInputs = [
```
There needs to be a blank line here. Just stop arguing with me about such trivial details. You’re not going to get your way regardless. If I don’t give my okay for this PR, it won’t get merged. That’s just how it is.
