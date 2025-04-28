From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Mon, 28 Apr 2025 06:23:35 +0000
Message-ID: <402425.rc2062960246@nixpkgs.nixlore.dev>
In-Reply-To: <402425.r2798086936@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev> <402425.r2798086936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2062960246
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-cli/package.nix b/pkgs/by-name/go/goframe-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "gf";
> +  version = "2.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cococolanosugar";

```suggestion
    owner = "gogf";
```
Please follow upstream's repo, not your fork.
