From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:41:38 +0000
Message-ID: <335603.rc1735526993@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.9856183d5926@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.9856183d5926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735526993
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -29,7 +26,7 @@ in
>              polkit.log("user " +  subject.user + " is attempting action " + action.id + " from PID " + subject.pid);
>            });
>  
> -          /* Allow any local user to do anything (dangerous!). */
> +          /* Allow lib.any local user to do lib.anything (dangerous!). */

revert (though this text is now quite funny)
