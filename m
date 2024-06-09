From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh-edit: init at 0.86.0
Date: Sun, 09 Jun 2024 16:09:47 +0000
Message-ID: <317474.rc1632344639@nixpkgs.nixlore.dev>
In-Reply-To: <317474.patch.8d39694f20ad@nixpkgs.nixlore.dev>
References: <317474@nixpkgs.nixlore.dev> <317474.patch.8d39694f20ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317474#discussion_r1632344639
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3118,6 +3118,22 @@ let
> [...]
> +        mktplcRef = {
> +          name = "remote-ssh-edit";
> +          publisher = "ms-vscode-remote";
> +          version = "0.47.2";
> +          hash = "sha256-LxFOxkcQNCLotgZe2GKc2aGWeP9Ny1BpD1XcTqB85sI=";
> +        };
> +        meta = {
> +          description = "This extension complements the Remote - SSH extension with syntax colorization, keyword intellisense, and simple snippets when editing SSH configuration files";

```suggestion
          description = "A Visual Studio Code extension that complements the Remote SSH extension with syntax colorization, keyword intellisense, and simple snippets when editing SSH configuration files";
```
