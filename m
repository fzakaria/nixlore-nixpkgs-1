From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kvantum theming broken on qt5
Date: Tue, 19 Nov 2024 08:37:30 +0000
Message-ID: <355277.c2485038169@nixpkgs.nixlore.dev>
In-Reply-To: <355277@nixpkgs.nixlore.dev>
References: <355277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355277#issuecomment-2485038169
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be an upstream issue. I was looking at the code but couldn't find a difference betweeen the Qt 5 and Qt 6 plugin that would cause this. In fact, I couldn't even find code that *would* respect `XDG_DATA_DIRS` at all.
