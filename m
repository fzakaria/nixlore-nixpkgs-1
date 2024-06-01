From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.enlight: init at 20240526.1150
Date: Sat, 01 Jun 2024 14:45:20 +0000
Message-ID: <316440.rc1623233497@nixpkgs.nixlore.dev>
In-Reply-To: <316440.patch.1e0a7cb43da7@nixpkgs.nixlore.dev>
References: <316440@nixpkgs.nixlore.dev> <316440.patch.1e0a7cb43da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316440#discussion_r1623233497
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "ichernyshovvv";
> +    repo = "grid.el";
> +    rev = "564eccf4e009955f1a6c268382d00e157d4eb302";
> +    hash = "sha256-3QDw4W3FbFvb2zpkDHAo9BJKxs3LaehyvUVJPKqS9RE=";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/ichernyshovvv/grid";

```suggestion
    homepage = "https://github.com/ichernyshovvv/grid.el";
```
