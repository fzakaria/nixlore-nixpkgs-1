From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Sun, 08 Dec 2024 15:25:30 +0000
Message-ID: <355484.rc1874924370@nixpkgs.nixlore.dev>
In-Reply-To: <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1874924370
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "git-worktree-switcher";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "mateusauler";
> +    repo = "git-worktree-switcher";
> +    rev = "refs/tags/${finalAttrs.version}-fork";
> +    hash = "sha256-fjY+ieUI7m/4gb68/1a+90aIc9iMyQortVd7oHN4STw=";

```suggestion
    hash = "sha256-N+bDsLEUM6FWhyliUav2n5hwMa5EEuVPoIK+Cja0DxA=";
```
