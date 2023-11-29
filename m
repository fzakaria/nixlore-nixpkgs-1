From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Wed, 29 Nov 2023 23:19:04 +0000
Message-ID: <270558.rc1409981099@nixpkgs.nixlore.dev>
In-Reply-To: <270558.patch.96bc94784d55@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev> <270558.patch.96bc94784d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#discussion_r1409981099
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -32,20 +32,6 @@ lib.makeScope pkgs.newScope (self:
>          fetchFromSavannah;
>      };
>  
> -    emacs28 = callPackage (self.sources.emacs28) inheritedArgs;

You are not merely setting 29 as default, you are effectively removing 28.

Put this on the description too.
