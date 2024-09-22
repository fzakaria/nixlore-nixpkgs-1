From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Sun, 22 Sep 2024 17:32:34 +0000
Message-ID: <342115.c2366884753@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-2366884753
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misterio77 I suspect that `qt6gtk2` might play a role in that.

Also pinging @thiagokokada @Scrumplex @linsui because you commited to the module recently
