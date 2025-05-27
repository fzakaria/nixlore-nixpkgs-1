From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 16:05:53 +0000
Message-ID: <392804.rc2109616728@nixpkgs.nixlore.dev>
In-Reply-To: <392804.rc2109608540@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.rc2109608540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109616728
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -79,18 +79,51 @@ in
> [...]
> +    )
>      (lib.mkRenamedOptionModule
>        [ "services" "gnome" "core-utilities" "enable" ]
>        [ "services" "gnome" "core-apps" "enable" ]
>      )
>    ];
>  
> +  meta = {

Restored.
