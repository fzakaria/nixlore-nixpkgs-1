From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.3 -> 4.5.0
Date: Sun, 15 Oct 2023 03:20:44 +0000
Message-ID: <261143.rc1359743659@nixpkgs.nixlore.dev>
In-Reply-To: <261143.rc1359736097@nixpkgs.nixlore.dev>
References: <261143@nixpkgs.nixlore.dev> <261143.rc1359736097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261143#discussion_r1359743659
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -6,23 +6,23 @@
>  , pipewire
>  , libpulseaudio
>  , xdg-utils
> -, electron_25
> +, electron

`electron` is `electron_27`

i can specify electron_27 yes
