From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basilk: init at 0.2.0
Date: Fri, 27 Dec 2024 18:59:01 +0000
Message-ID: <350812.rc1898672623@nixpkgs.nixlore.dev>
In-Reply-To: <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev> <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812#discussion_r1898672623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basilk/package.nix b/pkgs/by-name/ba/basilk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-ZYyRUqWbwAoNaGuCXJvqWTgUm5jNpihqvPe5SsfjEq4=";
> +
> +  meta = with lib; {
> +    description = "Terminal User Interface (TUI) to manage your tasks with minimal kanban logic";
> +    homepage = "https://github.com/gabalpha/basilk";
> +    license = licenses.asl20;

```suggestion
    homepage = "https://github.com/gabalpha/basilk";
    changelog = "https://github.com/GabAlpha/basilk/releases/tag/${version}";
    license = licenses.asl20;
```
