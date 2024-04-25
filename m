From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 19:58:30 +0000
Message-ID: <304943.rc1580055379@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.99d4cc70557c@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.99d4cc70557c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580055379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/win-inet-pton/default.nix b/pkgs/development/python-modules/win-inet-pton/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "57e35581c4b2c25650d931fe6d4b6c80cbb7fd27";
> +    hash = "sha256-dxrzQ6Nj4pR5WNc+RVDlA8ba7mvfBW5qB4i6Ai1gM2c=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  ];

  # has no tests
  doCheck = false;
```
