From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Tue, 16 Jun 2026 22:48:05 +0000
Message-ID: <342115.c4724263538@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-4724263538
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue as of 26.11 as well so far. Though, for me, only `mediawriter` fails to launch with configuring `qt = {};`. I can bear the pain of using `dd` and keep my other QT apps themed consistently with my system (because to me, the `GTK3` does not configure everything properly either).

I hope there will be a fix sometimes in the not too distant future, but seeing how long this has been an issue for, I really have little hope. I wish I knew how to fix it so that I could make a pull request, but I have no clue.
