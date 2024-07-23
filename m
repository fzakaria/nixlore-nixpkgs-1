From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 20:56:08 +0000
Message-ID: <329403.rc1688705947@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.585b762ec388@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.585b762ec388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688705947
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasalad/default.nix b/pkgs/development/python-modules/datasalad/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "datasalad";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "datalad";
> +    repo = "datasalad";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
