From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add 2 extensions
Date: Fri, 22 Mar 2024 23:27:54 +0000
Message-ID: <261740.rc1536364762@nixpkgs.nixlore.dev>
In-Reply-To: <261740.patch.6c5c83340ba9@nixpkgs.nixlore.dev>
References: <261740@nixpkgs.nixlore.dev> <261740.patch.6c5c83340ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261740#discussion_r1536364762
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -837,6 +837,22 @@ let
> [...]
> +          name = "vscode-pytest";
> +          publisher = "Cameron";
> +          version = "0.1.1";
> +          sha256 = "sha256-YU37a0Q+IXusXgwf9doxXLlYiyzkizbPjjdCZFxeDaA=";
> +        };
> +        meta = {
> +          description = "A Visual Studio Code extension that adds IntelliSense support for pytest fixtures";
> +          changelog = "https://github.com/cameronmaske/pytest-vscode/blob/master/CHANGELOG.md";

`changelog` should come before `description`.
