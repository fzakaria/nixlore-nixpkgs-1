From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:52:01 +0000
Message-ID: <333225.rc1736710987@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.8be168eb6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736710987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      inherit (nixosTests) canaille;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Lightweight Identity and Autorization Management";
> +    homepage = "https://canaille.readthedocs.io/en/latest/index.html";
> +    changelog = "https://gitlab.com/yaal/canaille/-/blob/main/CHANGES.rst";

```suggestion
    changelog = "https://gitlab.com/yaal/canaille/-/blob/${src.rev}/CHANGES.rst";
```
