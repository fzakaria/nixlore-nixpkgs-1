From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 07:07:10 +0000
Message-ID: <296088.rc1525838449@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088#discussion_r1525838449
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -153,7 +153,6 @@ in
>          "/sbin"
>          "/share/emacs"
>          "/share/hunspell"
> -        "/share/nano"

This should be added to the nano config
