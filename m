From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add override emacs-noc
Date: Thu, 02 Jan 2025 19:13:24 +0000
Message-ID: <370335.rc1901184306@nixpkgs.nixlore.dev>
In-Reply-To: <370335.patch.4f0ada906de2@nixpkgs.nixlore.dev>
References: <370335@nixpkgs.nixlore.dev> <370335.patch.4f0ada906de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370335#discussion_r1901184306
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -68,6 +68,10 @@ lib.makeScope pkgs.newScope (
>        noGui = true;
>      };
>  
> +    emacs30-noc = self.emacs30.override {
> +      withNativeCompilation = false;
> +    };

What is the motivation for this?
