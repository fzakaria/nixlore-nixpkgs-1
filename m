From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Keyd application mapping
Date: Sat, 13 Jan 2024 11:26:06 +0000
Message-ID: <279348.rc1451462508@nixpkgs.nixlore.dev>
In-Reply-To: <279348.patch.44c33507363e@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev> <279348.patch.44c33507363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348#discussion_r1451462508
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -126,10 +174,10 @@ in
>        # post-2.4.2 may need to set makeFlags in the derivation:
>        #
>        #     makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];

outdated comment
