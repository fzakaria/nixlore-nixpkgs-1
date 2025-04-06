From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 20:08:02 +0000
Message-ID: <396416.rc2030253378@nixpkgs.nixlore.dev>
In-Reply-To: <396416.patch.86733544de4f@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.patch.86733544de4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030253378
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -40,7 +41,7 @@ let
>          }
>          .${variant};
>  
> -      meta = {
> +      meta = meta // {

Similarly, change `meta // { ... }` to `{ ... } // meta`.
