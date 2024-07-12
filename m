From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen-go: init at 1.0.3
Date: Fri, 12 Jul 2024 10:16:45 +0000
Message-ID: <317444.rc1675641433@nixpkgs.nixlore.dev>
In-Reply-To: <317444.patch.3b744c958615@nixpkgs.nixlore.dev>
References: <317444@nixpkgs.nixlore.dev> <317444.patch.3b744c958615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317444#discussion_r1675641433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitizen-go/package.nix b/pkgs/by-name/co/commitizen-go/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # we can't obtain the commit hash when using fetchFromGithub
> +  commit_revision = "unspecified (nix build)";
> +
> +  src = fetchFromGitHub {
> +    owner = "lintingzhen";
> +    repo = "commitizen-go";
> +    rev = "v${version}";
> +    sha256 = "sha256-pAWdIQ3icXEv79s+sUVhQclsNcZg+PTZZ6I6JPo7pNg=";

```suggestion
    hash = "sha256-pAWdIQ3icXEv79s+sUVhQclsNcZg+PTZZ6I6JPo7pNg=";
```
