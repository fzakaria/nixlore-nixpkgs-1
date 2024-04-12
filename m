From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Fri, 12 Apr 2024 08:19:14 +0000
Message-ID: <303365.rc1562201173@nixpkgs.nixlore.dev>
In-Reply-To: <303365.rc1562044138@nixpkgs.nixlore.dev>
References: <303365@nixpkgs.nixlore.dev> <303365.rc1562044138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365#discussion_r1562201173
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -0,0 +1,14 @@
> +# Visual Studio Code Extensions
> +
> +## Conventions for adding new extensions
> +
> +* Extensions are named in the **lowercase** version of the extension's unique identifier. Which is found on the marketplace extension page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
> +  Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
> +
> +* Move extension to a discrete directory whenever the extension needs `extra parameters` and other files (such as `patches` or `components`). The parameters that exist in the global index file are utilities shared by many extensions. Parameters that are specific to an extension or that are not globally used shouldn't be added to the global index page.

I have reworded it. Feel free to provide further feedback.
