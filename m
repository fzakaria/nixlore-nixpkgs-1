From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: specify that mebibytes are used when it's ambiguous
Date: Fri, 11 Jul 2025 12:59:21 +0000
Message-ID: <424169.rc2200670470@nixpkgs.nixlore.dev>
In-Reply-To: <424169.patch.7159ab6f4342@nixpkgs.nixlore.dev>
References: <424169@nixpkgs.nixlore.dev> <424169.patch.7159ab6f4342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424169#discussion_r2200670470
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -80,8 +80,7 @@ in
>        type = types.int;
>        default = 8;
>        description = ''
> -        Gap in front of the /boot/firmware partition, in mebibytes (1024×1024

@teto, I got the idea for the 1024×1024 from here, but just mebibytes without anything else is probably the best option.
