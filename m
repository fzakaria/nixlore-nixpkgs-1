From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: Fix icon missing on GNOME
Date: Tue, 03 Jun 2025 14:47:05 +0000
Message-ID: <413506.c2935697827@nixpkgs.nixlore.dev>
In-Reply-To: <413506@nixpkgs.nixlore.dev>
References: <413506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413506#issuecomment-2935697827
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I'm not familiar with GNOME, I'm not sure if I can achieve the same result as your patch, but I just wanted to warn you that the patch might not be complete enough.

Maybe you are referring `Mini Apps` like windows? Unfortunately, these windows do not have any recognizable info (TL;DR:  `wmClass` is empty), so I don't think window manager can put `wechat` icon on them.

Seems no feasible workaround on my side.
