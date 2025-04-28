From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: 0.1.27->0.2.0
Date: Mon, 28 Apr 2025 08:14:08 +0000
Message-ID: <401943.rc2063140694@nixpkgs.nixlore.dev>
In-Reply-To: <401943.rc2063056731@nixpkgs.nixlore.dev>
References: <401943@nixpkgs.nixlore.dev> <401943.rc2063056731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401943#discussion_r2063140694
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
> @@ -4,48 +4,37 @@
>    editorconfig,
>    f,
>    fetchFromGitHub,
> +  jsonrpc,
>    replaceVars,

Do you forget to push your fix?
