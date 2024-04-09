From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 09 Apr 2024 12:07:24 +0000
Message-ID: <281710.c2044992906@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2044992906
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We agree that it is still not working with the nixos firefox module, right? I don't have firefox anywhere else in my config than with `programs.firefox.enable = true` and the workaround cited above (having `native-messaging-hosts` in `~/.mozilla`) was necessary for me to get tridactyl to work. My conf: https://github.com/sweenu/nixfiles/blob/a78162c886394736cd9d9089b2719229d51489c3/profiles/graphical/firefox/default.nix
