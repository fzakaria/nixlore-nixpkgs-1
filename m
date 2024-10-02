From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redmine: Allow specifying an IP address Redmine should bind to
Date: Wed, 02 Oct 2024 13:36:06 +0000
Message-ID: <345617.rc1784543942@nixpkgs.nixlore.dev>
In-Reply-To: <345617.rc1784526845@nixpkgs.nixlore.dev>
References: <345617@nixpkgs.nixlore.dev> <345617.rc1784526845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345617#discussion_r1784543942
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -74,6 +74,12 @@ in
>          description = "Group under which Redmine is ran.";
>        };
>  
> +      address = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0";

My Redmine instance doesn't have that parameter and it's listening on 0.0.0.0. No idea why that is the case but I trust my Redmine instance rather than this guide.
