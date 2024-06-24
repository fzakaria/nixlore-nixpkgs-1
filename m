From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Mon, 24 Jun 2024 18:57:58 +0000
Message-ID: <322192.rc1651487633@nixpkgs.nixlore.dev>
In-Reply-To: <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev> <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#discussion_r1651487633
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/listparser/default.nix b/pkgs/development/python-modules/listparser/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
