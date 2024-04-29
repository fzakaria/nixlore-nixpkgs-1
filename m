From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.flake8: init at 2023.6.0
Date: Mon, 29 Apr 2024 23:44:00 +0000
Message-ID: <307449.rc1583931692@nixpkgs.nixlore.dev>
In-Reply-To: <307449.patch.2fadfa04047d@nixpkgs.nixlore.dev>
References: <307449@nixpkgs.nixlore.dev> <307449.patch.2fadfa04047d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307449#discussion_r1583931692
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1822,7 +1822,7 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot-chat";
> -          version = "0.14.2024032901";  # compatible with vscode 1.88.1
> +          version = "0.14.2024032901"; # compatible with vscode 1.88.1

```suggestion
          version = "0.14.2024032901"; # compatible with vscode 1.88.1
```
If you just rebase, you won't have to fix this here.
