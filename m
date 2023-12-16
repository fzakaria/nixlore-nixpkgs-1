From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Sat, 16 Dec 2023 13:18:48 +0000
Message-ID: <271968.rc1428808002@nixpkgs.nixlore.dev>
In-Reply-To: <271968.rc1428764532@nixpkgs.nixlore.dev>
References: <271968@nixpkgs.nixlore.dev> <271968.rc1428764532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271968#discussion_r1428808002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -96,10 +96,9 @@ in
>        description = lib.mdDoc ''
>          The maximum attachment size in MB.
>  
> -        Note: Since roundcube only uses 70% of max upload values configured in php
> -        30% is added automatically to [](#opt-services.roundcube.maxAttachmentSize).
> +        Note: Since there is some overhead in encoding attachments 37% is added automatically to offset this

I'd also like to see https://github.com/roundcube/roundcubemail/issues/7979#issuecomment-808879209 referenced (and why we chose 37%).
