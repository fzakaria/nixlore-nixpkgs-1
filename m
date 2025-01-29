From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Wed, 29 Jan 2025 18:53:06 +0000
Message-ID: <356778.rc1934415874@nixpkgs.nixlore.dev>
In-Reply-To: <356778.patch.5ad45e8e4d6f@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.patch.5ad45e8e4d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1934415874
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +  ];

```suggestion
```
Can leave them out completely too
