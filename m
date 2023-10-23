From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Czkawka missing .desktop file for GUI
Date: Mon, 23 Oct 2023 02:54:57 +0000
Message-ID: <262665.c1774353920@nixpkgs.nixlore.dev>
In-Reply-To: <262665@nixpkgs.nixlore.dev>
References: <262665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262665#issuecomment-1774353920
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried cloning without the `--depth=1` and ran the previous command and also `nix-shell -p nixpkgs-review` followed by `nixpkgs-review pr 262720` and then I tried it with `nixpkgs-review pr -p czkawka 262720`

The first two times, I ran out of RAM and my laptop's screen froze while the fans were going full speed, and I had to hard-reboot my computer. The third time, I cut the test short as soon as I hit 7.4/7.7 GB of RAM filled.
