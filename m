From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granian: init at 1.5.2
Date: Tue, 27 Aug 2024 17:32:31 +0000
Message-ID: <337746.rc1733276398@nixpkgs.nixlore.dev>
In-Reply-To: <337746.patch.ae9471fd64ee@nixpkgs.nixlore.dev>
References: <337746@nixpkgs.nixlore.dev> <337746.patch.ae9471fd64ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337746#discussion_r1733276398
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "granian";
> +  version = "1.5.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "emmett-framework";
> +    repo = pname;

```suggestion
    repo = "granian";
```

`pname` in URLs is discouraged, and it's overused elsewhere as well
