From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gorched: init at 1.6
Date: Sat, 17 May 2025 13:54:42 +0000
Message-ID: <407903.rc2094128786@nixpkgs.nixlore.dev>
In-Reply-To: <407903.patch.7baa40360eb4@nixpkgs.nixlore.dev>
References: <407903@nixpkgs.nixlore.dev> <407903.patch.7baa40360eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407903#discussion_r2094128786
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gorched/package.nix b/pkgs/by-name/go/gorched/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir ./cmd/gorched
> +    mv ./cmd/main.go ./cmd/gorched/main.go
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = ''Gorched is terminal based game written in Go inspired by "The Mother of all games" Scorched Earth'';

```suggestion
    description = ''Terminal based game written in Go inspired by "The Mother of all games" Scorched Earth'';
```
