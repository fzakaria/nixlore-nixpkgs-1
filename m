From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Tue, 09 Jan 2024 23:50:50 +0000
Message-ID: <279894.rc1446734638@nixpkgs.nixlore.dev>
In-Reply-To: <279894.rc1446673452@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev> <279894.rc1446673452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#discussion_r1446734638
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -296,6 +296,17 @@ in
>          '';
>        };
>  
> +      authorizedKeysInHomedir = mkOption {
> +        type = types.bool;
> +        default = true;

Done!
