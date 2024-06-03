From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fcitx5: 5.1.9 -> 5.1.10
Date: Mon, 03 Jun 2024 04:19:32 +0000
Message-ID: <316403.c2144246777@nixpkgs.nixlore.dev>
In-Reply-To: <316403@nixpkgs.nixlore.dev>
References: <316403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316403#issuecomment-2144246777
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconding the backport, currently 5.1.9 is unusable in some environments (like kitty under sway), and it doesn't seem like it will be fixed in those places anytime soon.

Unsure if we want to backport just the fcitx5 change, a bit hesitant because fcitx5 changes have been very rarely backported in the past from what I can see.
