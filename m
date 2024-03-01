From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 13:26:08 +0000
Message-ID: <286522.c1973201108@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973201108
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since Fcitx5-configtool is still using Qt5, I can't use that in KDE 6 to type in Korean. Is there any other alternatives I can use?

You should still be able to use the standalone fcitx5-configtool (not the one in kde settings). Sadly fixing this for Plasma 6 means breaking it for all Plasma 5 users.
