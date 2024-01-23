From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] narsil: init at 1.3.0-49-gc042b573a
Date: Tue, 23 Jan 2024 09:16:05 +0000
Message-ID: <282484.rc1462956883@nixpkgs.nixlore.dev>
In-Reply-To: <282484.patch.2451429628d6@nixpkgs.nixlore.dev>
References: <282484@nixpkgs.nixlore.dev> <282484.patch.2451429628d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282484#discussion_r1462956883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "narsil";
> +  version = "1.3.0-49-gc042b573a";
> +
> +  src = fetchFromGitHub {
> +    owner = "NickMcConnell";
> +    repo = "NarSil";
> +    rev = version;
> +    sha256 = "sha256-lVGG4mppsnDmjMFO8YWsLEJEhI3T+QO3z/pCebe0Ai8=";

```suggestion
    hash = "sha256-lVGG4mppsnDmjMFO8YWsLEJEhI3T+QO3z/pCebe0Ai8=";
```
