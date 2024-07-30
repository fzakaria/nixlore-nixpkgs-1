From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fish-bd: init at 1.3.3
Date: Tue, 30 Jul 2024 07:05:04 +0000
Message-ID: <318932.rc1696426872@nixpkgs.nixlore.dev>
In-Reply-To: <318932.patch.b85717adbea7@nixpkgs.nixlore.dev>
References: <318932@nixpkgs.nixlore.dev> <318932.patch.b85717adbea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318932#discussion_r1696426872
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-bd.nix b/pkgs/shells/fish/plugins/fish-bd.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-GeWjoakXa0t2TsMC/wpLEmsSVGhHFhBVK3v9eyQdzv0=";
> +  };
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Quickly go back to a parent directory up in your current working directory tree";

Description can be more consistent with [existing fish plugins](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=fishPlugins).

```suggestion
    description = "Fish plugin to quickly go back to a parent directory up in your current working directory tree";
```
