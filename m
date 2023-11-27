From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tribler: 7.11.0 -> 7.13.0
Date: Mon, 27 Nov 2023 05:50:25 +0000
Message-ID: <270350.rc1405643430@nixpkgs.nixlore.dev>
In-Reply-To: <270350.patch.b25918f6fd9d@nixpkgs.nixlore.dev>
References: <270350@nixpkgs.nixlore.dev> <270350.patch.b25918f6fd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270350#discussion_r1405643430
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/human-readable/default.nix b/pkgs/development/python-modules/human-readable/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "human_readable";
> +    inherit version;
> +    hash = "sha256-VybqyJBm7CXRREehc+ZFqFUYRkXQJOswZwXiv7tg8MA=";
> +  };
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
