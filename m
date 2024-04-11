From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.supermaven.supermaven: init at 0.1.42
Date: Thu, 11 Apr 2024 18:04:55 +0000
Message-ID: <303313.rc1561421259@nixpkgs.nixlore.dev>
In-Reply-To: <303313.patch.12a172cd2ab2@nixpkgs.nixlore.dev>
References: <303313@nixpkgs.nixlore.dev> <303313.patch.12a172cd2ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303313#discussion_r1561421259
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4099,6 +4099,26 @@ let
> [...]
> +        mktplcRef = {
> +          hash = "sha256-O3AN8fy28ZSun+k6MJnJdFcmwDDE21ib+I9HtDE0JwU=";
> +          name = "supermaven";
> +          publisher = "supermaven";
> +          version = "0.1.42";
> +        };
> +        meta = {
> +          description = "The fastest copilot";

```suggestion
          description = "The fastest copilot";
```
Can you improve description mentioning it is a Visual Studio Code extension? Like:
> "A Visual Studio Code extension for code completion suggestions"
(Main point being to point out it is a VSCode extension. Feel free to word it differently, if you wish.)
