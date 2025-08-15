From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.nsd.vscode-epics: init at 1.1.0
Date: Fri, 15 Aug 2025 11:01:17 +0000
Message-ID: <355941.rc2278798255@nixpkgs.nixlore.dev>
In-Reply-To: <355941.patch.c45a3c360458@nixpkgs.nixlore.dev>
References: <355941@nixpkgs.nixlore.dev> <355941.patch.c45a3c360458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355941#discussion_r2278798255
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3803,6 +3801,20 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-epics";
> +          publisher = "nsd";
> +          version = "1.1.0";
> +          hash = "sha256-ljd0UFFv0hA5jiM6xl4xOjM+z7u9I+H8O/j6m/U5U2c=";
> +        };
> +        meta = {
> +          description = "EPICS syntax highlighting and tools.";

```suggestion
          description = "EPICS syntax highlighting and tools";
```
Not end with a period
