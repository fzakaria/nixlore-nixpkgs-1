From: "LulzFTW" <LulzFTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 10:34:06 +0000
Message-ID: <284912.c1916547757@nixpkgs.nixlore.dev>
In-Reply-To: <284912@nixpkgs.nixlore.dev>
References: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912#issuecomment-1916547757
X-GitHub-Login: LulzFTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this issue. Adding `qqc2-breeze-style` and `qqc2-desktop-style` to `environment.systemPackages` alone didn't fix it for me. I needed to set `qt.enable = true;` as well for it to work.
