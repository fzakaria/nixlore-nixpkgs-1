From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:08:44 +0000
Message-ID: <267983.rc1409617704@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.0ebd39b5418c@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.0ebd39b5418c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409617704
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -12,7 +12,6 @@ let
>      mkDefault
>      mkIf
>      mkOption
> -    stringAfter

Nice. I wish we could just push this one commit now.
