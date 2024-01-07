From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: various cleanup
Date: Sun, 07 Jan 2024 06:03:18 +0000
Message-ID: <279294.rc1443941324@nixpkgs.nixlore.dev>
In-Reply-To: <279294.rc1443941071@nixpkgs.nixlore.dev>
References: <279294@nixpkgs.nixlore.dev> <279294.rc1443941071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279294#discussion_r1443941324
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
> @@ -20,7 +20,6 @@
>  , enchant
>  , gdk-pixbuf
>  , libGL
> -, libuv

But as long as sd-event is available, libuv is no searched/linked to the output. So this has always been a nop.
