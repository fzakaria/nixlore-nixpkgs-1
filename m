From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:50:08 +0000
Message-ID: <333225.rc1736705275@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736705275
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  };
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "canaille";
> +  version = "0.0.54";
> +  pyproject = true;
> +
> +  disabled = python.pkgs.pythonOlder "3.9";

```suggestion
  disabled = python.pythonOlder "3.9";
```
