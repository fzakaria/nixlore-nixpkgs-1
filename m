From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] dbeaver-bin: fix crash at startup
Date: Tue, 20 Aug 2024 20:11:41 +0000
Message-ID: <335923.c2299681790@nixpkgs.nixlore.dev>
In-Reply-To: <335923@nixpkgs.nixlore.dev>
References: <335923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335923#issuecomment-2299681790
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you remove `(cherry picked and adapted from commit https://github.com/mausch/nixpkgs/commit/da69826d745bdad0f2d9fc00830403387c6f3eb7)` from commit description and prefix the commit message with [24.05] ?

CI doesn't like it otherwise
