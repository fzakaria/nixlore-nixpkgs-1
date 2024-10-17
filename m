From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cabal chat cli
Date: Thu, 17 Oct 2024 20:32:02 +0000
Message-ID: <346496.rc1805393003@nixpkgs.nixlore.dev>
In-Reply-To: <346496.patch.c3ea05dab6b9@nixpkgs.nixlore.dev>
References: <346496@nixpkgs.nixlore.dev> <346496.patch.c3ea05dab6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346496#discussion_r1805393003
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal-cli/package.nix b/pkgs/by-name/ca/cabal-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-DZ+F+pgPc8WuiBhLgxNO5es5lA996fJdvZyg6QjfrHg=";
> +  };
> +
> +  npmDepsHash = "sha256-Oqyx6pytDrYg1JbHawKxnnWEJxaFUaM9LcREizh3LFQ=";
> +
> +  dontNpmBuild = true;
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";

```suggestion
  env.NODE_OPTIONS = "--openssl-legacy-provider";
```
