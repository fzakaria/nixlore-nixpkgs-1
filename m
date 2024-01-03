From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] copilot-el: init at d4fa14cea818e041b4a536c5052cf6d28c7223d7
Date: Wed, 03 Jan 2024 10:43:38 +0000
Message-ID: <277103.rc1440308273@nixpkgs.nixlore.dev>
In-Reply-To: <277103.patch.feaa48eb3c56@nixpkgs.nixlore.dev>
References: <277103@nixpkgs.nixlore.dev> <277103.patch.feaa48eb3c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277103#discussion_r1440308273
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -21,6 +21,8 @@ in
>  
>    control-lock = callPackage ./manual-packages/control-lock { };
>  
> +  copilot-el = callPackage ./manual-packages/copilot-el { };

This should just be copilot. https://github.com/copilot-emacs/copilot.el/blob/main/copilot.el#L862
