From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen-go: init at 1.0.3
Date: Fri, 12 Jul 2024 10:16:15 +0000
Message-ID: <317444.rc1675640792@nixpkgs.nixlore.dev>
In-Reply-To: <317444.patch.3b744c958615@nixpkgs.nixlore.dev>
References: <317444@nixpkgs.nixlore.dev> <317444.patch.3b744c958615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317444#discussion_r1675640792
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commitizen-go/package.nix b/pkgs/by-name/co/commitizen-go/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [musl];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-X \"github.com/lintingzhen/commitizen-go/cmd.revision=${commit_revision}\""
> +    "-X \"github.com/lintingzhen/commitizen-go/cmd.version=${version}\""

```suggestion
    "-X github.com/lintingzhen/commitizen-go/cmd.version=${version}"
```
