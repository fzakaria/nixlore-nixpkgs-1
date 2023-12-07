From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Thu, 07 Dec 2023 18:02:46 +0000
Message-ID: <272670.c1845857413@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1845857413
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce this issue on nixos-unstable, but only when tor-browser is running on xwayland, by setting `MOZ_ENABLE_WAYLAND=1` to force it running on wayland, the issue goes away.
