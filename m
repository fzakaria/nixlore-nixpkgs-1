From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:36:34 +0000
Message-ID: <301921.rc1554431415@nixpkgs.nixlore.dev>
In-Reply-To: <301921.patch.3cce2022ec51@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.patch.3cce2022ec51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554431415
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix
> @@ -1,54 +1,23 @@
> [...]
> +      --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
>    '';
> 
>    meta = {
> -    description = "Live Share lets you achieve greater confidence at speed by streamlining collaborative editing, debugging, and more in real-time during development";
> +    description = "Real-time collaborative development for VS Code";
>      homepage = "https://aka.ms/vsls-docs";
> +    changelog = "https://marketplace.visualstudio.com/items/MS-vsliveshare.vsliveshare/changelog";

Optional:

Would you mind following alphabetical order for `meta.changelog`?
(To move `changelog` to before `description`.)

Btw, `meta.broken` is an exception to alphabetical order to avoid git conflicts. (It is not the case here, just commenting to explain why it's unusual.)
