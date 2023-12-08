From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 14:05:14 +0000
Message-ID: <272670.c1847220222@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847220222
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thinks the issue is due to the wrapper wiping GTK_IM_MODULE and other input method related environment variables.
