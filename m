From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix build; switch from qt5 to qt6
Date: Tue, 21 Nov 2023 16:15:10 +0000
Message-ID: <268874.c1821232409@nixpkgs.nixlore.dev>
In-Reply-To: <268874@nixpkgs.nixlore.dev>
References: <268874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268874#issuecomment-1821232409
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just curious, what issues were you getting that you needed to change the `BUILD_TARGET` and `INSTALL_TARGET` stuff upstream?

I really only needed the patch from https://github.com/NixOS/nixpkgs/pull/263951#issuecomment-1797306203 but also needed the upstream commit from https://github.com/NixOS/nixpkgs/pull/265987/files#diff-44382681a0796856d63801d3a010b4c02bdf755c310bd6df2b51b8aa6dee7424R28-R34 since there was a regression in shiboken 6.6.0 (which I'm also unsure how you managed to build it without that)
