From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: enable on darwin
Date: Tue, 30 Apr 2024 18:58:49 +0000
Message-ID: <307801.rc1585352899@nixpkgs.nixlore.dev>
In-Reply-To: <307801.rc1585109126@nixpkgs.nixlore.dev>
References: <307801@nixpkgs.nixlore.dev> <307801.rc1585109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307801#discussion_r1585352899
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -55,7 +55,7 @@ buildGoModule rec {
>      description = "Music streaming server / subsonic server API implementation";
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ autrimpo ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

I agree that the defaults here make sense, because it's a go program, and is likely to work anywhere that go works. So I've made the suggested change, thanks.
