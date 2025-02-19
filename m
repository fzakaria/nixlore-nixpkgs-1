From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 20:17:25 +0000
Message-ID: <371541.rc1962317711@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960095870@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960095870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1962317711
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount/3.nix b/pkgs/development/python-modules/beancount/3.nix
> @@ -0,0 +1,70 @@
> [...]
> +    flex
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [

Removed `propagatedBuildInputs`
