From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Sun, 17 Mar 2024 19:00:09 +0000
Message-ID: <296697.rc1527591601@nixpkgs.nixlore.dev>
In-Reply-To: <296697.rc1527588811@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.rc1527588811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1527591601
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +      exec = "vesktop %U";
> +      icon = "vesktop";
> +      startupWMClass = "Vesktop";
> +      genericName = "Internet Messenger";
> +      keywords = [ "discord" "vencord" "electron" "chat" ];
> +      categories = [ "Network" "InstantMessaging" "Chat" ];
> +    })
> +  ];

yep ^^

It's already removed @ my version locally :sweat_smile:
