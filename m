From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd-oomd: add After=systemd-sysusers.service
Date: Fri, 11 Jul 2025 13:12:13 +0000
Message-ID: <424035.rc2200705599@nixpkgs.nixlore.dev>
In-Reply-To: <424035.patch.dd88db29ed76@nixpkgs.nixlore.dev>
References: <424035@nixpkgs.nixlore.dev> <424035.patch.dd88db29ed76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424035#discussion_r2200705599
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
> @@ -45,6 +45,7 @@ in
>        "systemd-oomd.service"
>        "systemd-oomd.socket"
>      ];
> +    systemd.services.systemd-oomd.after = [ "systemd-sysusers.service" ];

Please add a comment when this can be dropped again.
