From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkdocs-rss-plugin: init at 1.8.0
Date: Wed, 20 Mar 2024 14:20:29 +0000
Message-ID: <277350.rc1532166996@nixpkgs.nixlore.dev>
In-Reply-To: <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev> <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350#discussion_r1532166996
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "MkDocs plugin to generate a RSS feeds for created and updated pages, using git log and YAML frontmatter (page.meta).";
> +    homepage = "https://github.com/Guts/mkdocs-rss-plugin";

```suggestion
    homepage = "https://github.com/Guts/mkdocs-rss-plugin";
    changelog = "https://github.com/Guts/mkdocs-rss-plugin/blob/${version}/CHANGELOG.md";
```
