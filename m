From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Wed, 22 May 2024 16:43:03 +0000
Message-ID: <313440.c2125278519@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2125278519
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is the right place to report it, but my Hyprland seems to be crashing with this PR, whereas it works for Arch users with the new driver. Here are the logs (on v0.39.1, I also tried v0.40.0, and the xwayland-rewrite branch, but no luck): https://0x0.st/XZsN.log

Can you confirm it is working without this PR, because it looks similar to https://www.reddit.com/r/hyprland/comments/1cva5g8/latest_version_crashing_on_nvidia/ which isn't using the new driver.
