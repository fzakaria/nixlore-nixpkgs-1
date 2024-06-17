From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.bierner.comment-tagged-templates: init at 0.3.3
Date: Mon, 17 Jun 2024 14:28:39 +0000
Message-ID: <320525.rc1642912126@nixpkgs.nixlore.dev>
In-Reply-To: <320525.rc1642903722@nixpkgs.nixlore.dev>
References: <320525@nixpkgs.nixlore.dev> <320525.rc1642903722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320525#discussion_r1642912126
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -17,7 +16,6 @@
>    vscode-utils,
>    zlib,
>  }:
> -

I have just executed `nixfmt default.nix` and it did not cause those changes. 
I don't think `nixfmt` enforces removing line breaks.
