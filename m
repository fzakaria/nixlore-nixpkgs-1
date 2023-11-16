From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates
Date: Thu, 16 Nov 2023 13:41:33 +0000
Message-ID: <267871.rc1395711456@nixpkgs.nixlore.dev>
In-Reply-To: <267871.rc1395681141@nixpkgs.nixlore.dev>
References: <267871@nixpkgs.nixlore.dev> <267871.rc1395681141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267871#discussion_r1395711456
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
> @@ -55,7 +55,7 @@ def build_attr(nixpkgs, attr: str) -> str:
>  
>  if __name__ == "__main__":
>      cwd = dirname(abspath(__file__))
> -    nixpkgs = abspath(join(cwd, "../../../../../.."))
> +    nixpkgs = abspath(join(cwd, "../../../../../../.."))

It should point to root of nixpkgs repo. Unsure on the original reasoning, but without this change, this script fails to execute.
