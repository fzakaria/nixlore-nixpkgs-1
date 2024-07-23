From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 20:54:39 +0000
Message-ID: <329403.rc1688704320@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.8a10b16cfa1c@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.8a10b16cfa1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688704320
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outdated/default.nix b/pkgs/development/python-modules/outdated/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "outdated";
> +  version = "0.2.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "alexmojaki";
> +    repo = "outdated";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
