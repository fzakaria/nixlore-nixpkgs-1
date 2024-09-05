From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynslookup: init at 1.8.1
Date: Thu, 05 Sep 2024 01:50:22 +0000
Message-ID: <339626.rc1744699672@nixpkgs.nixlore.dev>
In-Reply-To: <339626.patch.c9fcbdf69b39@nixpkgs.nixlore.dev>
References: <339626@nixpkgs.nixlore.dev> <339626.patch.c9fcbdf69b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339626#discussion_r1744699672
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynslookup/default.nix b/pkgs/development/python-modules/pynslookup/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "pynslookup";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-cb8oyI8D8SzBP+tm1jGPPshJYhPegYOH0RwIH03/K/A=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [ dnspython ];

```suggestion
  dependencies = [ dnspython ];
```
