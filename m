From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Sun, 10 Mar 2024 14:39:20 +0000
Message-ID: <293730.c1987255229@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-1987255229
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ibus seems not work on Gnome + wayland

According to [#archlinux-cn-appearence](https://matrix.to/#/!UdcRVLCUPlBpwjoUET:nichi.co/$7VVA8KvyRtFv1VBOzlJZ96GvFLk0IG90MSuNalxCULk?via=mozilla.org&via=nichi.co&via=matrix.org), it seems to be an upstream issue. You may use `fcitx5` + `kimpanel` instead.
