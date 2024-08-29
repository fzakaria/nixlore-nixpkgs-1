From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:50:27 +0000
Message-ID: <333225.rc1736706139@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736706139
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  disabled = python.pkgs.pythonOlder "3.9";
> +
> +  src = fetchFromGitLab {
> +    owner = "yaal";
> +    repo = "canaille";
> +    rev = version;
> +    sha256 = "sha256-MowvgZsb4i0hsqQbOsPl0dbLxxW0J1KAqAz2xEQ+Yks=";

```suggestion
    hash = "sha256-MowvgZsb4i0hsqQbOsPl0dbLxxW0J1KAqAz2xEQ+Yks=";
```
