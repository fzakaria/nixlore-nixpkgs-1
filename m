From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 21:02:48 +0000
Message-ID: <301921.rc1554294110@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554280537@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554280537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554294110
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -24,6 +24,7 @@
>  , typst-lsp
>  , typst-preview
>  , autoPatchelfHook
> +, xsel

My understanding was that separate separate files were used for complex additions (lots of additional dependencies, complex patching logic, etc). Which this package used to have (it bundled a native service, which required quite a bit of support from us to make work), but no longer needs. At this point it's on par with several other extensions (`azdavis.millet`, `b4dm4n.vscode-nixpkgs-fmt`, `mgt19937.typst-preview`, etc.).

I've added a note to the import to more easily see why it's being used; is this a reasonable compromise?
