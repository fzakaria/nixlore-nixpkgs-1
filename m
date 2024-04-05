From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 20:45:48 +0000
Message-ID: <301921.rc1554280537@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554280537
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -24,6 +24,7 @@
>  , typst-lsp
>  , typst-preview
>  , autoPatchelfHook
> +, xsel

If this extension needs extra parameters it is ideal to keep it in a separate directory. Because in case the extension is removed no one remembers to remove these parameters from the global index.
Usually we break down in directories when there are other files (patches or components).
But as that is already the case and you are reversing it, I don't think this is a good change.
