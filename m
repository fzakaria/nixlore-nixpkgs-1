From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redmine: Allow specifying an IP address Redmine should bind to
Date: Wed, 02 Oct 2024 15:44:52 +0000
Message-ID: <345617.rc1784807051@nixpkgs.nixlore.dev>
In-Reply-To: <345617.rc1784526845@nixpkgs.nixlore.dev>
References: <345617@nixpkgs.nixlore.dev> <345617.rc1784526845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345617#discussion_r1784807051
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

This setting has nothing to do with the socket. I also set up new instances with the same behaviour. I'm just using the Redmine NixOS Module.
