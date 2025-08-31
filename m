From: "EliteAMDGamer" <EliteAMDGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Sun, 31 Aug 2025 15:12:14 +0000
Message-ID: <409986.c3240213655@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3240213655
X-GitHub-Login: EliteAMDGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time when its merged will i need to remove ```environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";``` from my configuration?
