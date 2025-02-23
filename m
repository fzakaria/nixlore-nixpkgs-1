From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.20.0 -> 0.20.1
Date: Sun, 23 Feb 2025 11:29:39 +0000
Message-ID: <384475.c2676801173@nixpkgs.nixlore.dev>
In-Reply-To: <384475@nixpkgs.nixlore.dev>
References: <384475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384475#issuecomment-2676801173
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it fails because of the same reason on 0.20.0. https://cache.nixos.org/log/4dyk3mnlpyg7nr48qziy208975xr2j5h-clipcat-0.20.0.drv. We can set badPlatforms for darwin.
