From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Add security.pam.fprintd.enable option
Date: Fri, 09 Jan 2026 20:24:08 +0000
Message-ID: <405034.rc2677524133@nixpkgs.nixlore.dev>
In-Reply-To: <405034.patch.c5e05b628d92@nixpkgs.nixlore.dev>
References: <405034@nixpkgs.nixlore.dev> <405034.patch.c5e05b628d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405034#discussion_r2677524133
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1784,6 +1784,20 @@ in
>        };
>      };
>  
> +    security.pam.fprintd = {

I am not sure about the name, maybe `security.pam.fprintAuthDefault`, but I am unsure if it's better, maybe some has a better idea. This indicates that this option enabled will cause all pam module to use `pam_fprintd.so`.

Also it should be mentioned in description.
