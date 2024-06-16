From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.continue.continue: 0.8.25 -> 0.8.40
Date: Sun, 16 Jun 2024 17:00:25 +0000
Message-ID: <318813.rc1641919698@nixpkgs.nixlore.dev>
In-Reply-To: <318813.patch.a1c5b0fe2aa0@nixpkgs.nixlore.dev>
References: <318813@nixpkgs.nixlore.dev> <318813.patch.a1c5b0fe2aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318813#discussion_r1641919698
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -948,26 +948,26 @@ let
> [...]
>                };
>              };
>            in
>            {
>              name = "continue";
>              publisher = "Continue";
> -            version = "0.8.25";
> +            version = "0.8.40";

```suggestion
            version = "0.9.159";
```
Current upstream version is at `0.9.159`. Consider upgrading.
