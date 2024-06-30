From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Sun, 30 Jun 2024 02:19:07 +0000
Message-ID: <319146.rc1660054680@nixpkgs.nixlore.dev>
In-Reply-To: <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1660054680
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      dep-tree is a tool for interactively visualizing the complexity of a code base.
> +      It helps analyze the interconnectedness of the codebase and create goals to improve maintainability.
> +    '';
> +    homepage = "https://github.com/gabotechs/dep-tree";
> +    changelog = "https://github.com/gabotechs/dep-tree/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
```
