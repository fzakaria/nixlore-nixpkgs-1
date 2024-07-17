From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.fill-labs.dependi: init at 0.7.2
Date: Wed, 17 Jul 2024 15:51:38 +0000
Message-ID: <327812.rc1681298611@nixpkgs.nixlore.dev>
In-Reply-To: <327812.patch.9b1c99efb497@nixpkgs.nixlore.dev>
References: <327812@nixpkgs.nixlore.dev> <327812.patch.9b1c99efb497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327812#discussion_r1681298611
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1814,6 +1814,23 @@ let
> [...]
> +          name = "dependi";
> +          publisher = "fill-labs";
> +          version = "0.7.1";
> +          hash = "sha256-RCEh3cy4JVwdEEY3LVAj+0yDQ/6KgvL3QvQEbU5EfYw=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/fill-labs.dependi/changelog";
> +          description = "Empowers developers to efficiently manage dependencies and address vulnerabilities in Rust, Go, JavaScript, and Python projects.";

```suggestion
          description = "VSCode extension for managing dependencies and address vulnerabilities in Rust, Go, JavaScript, and Python projects";
```
