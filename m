From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.doubleratchet: init at 1.1.0
Date: Thu, 15 May 2025 19:58:20 +0000
Message-ID: <402718.rc2091874142@nixpkgs.nixlore.dev>
In-Reply-To: <402718.patch.eb434087ee8d@nixpkgs.nixlore.dev>
References: <402718@nixpkgs.nixlore.dev> <402718.patch.eb434087ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402718#discussion_r2091874142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubleratchet/default.nix b/pkgs/development/python-modules/doubleratchet/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "doubleratchet" ];
> +
> +  meta = {
> +    description = "Python implementation of the Double Ratchet algorithm";
> +    homepage = "https://github.com/Syndace/python-doubleratchet";
> +    changelog = "https://github.com/Syndace/python-doubleratchet/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Syndace/python-doubleratchet/blob/${src.tag}/CHANGELOG.md";
```
