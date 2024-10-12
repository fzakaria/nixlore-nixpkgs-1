From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] legcord: init at 1.0.1, armcord: remove, add throw with migration details
Date: Sat, 12 Oct 2024 00:11:34 +0000
Message-ID: <347988.c2408256485@nixpkgs.nixlore.dev>
In-Reply-To: <347988@nixpkgs.nixlore.dev>
References: <347988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347988#issuecomment-2408256485
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite sure what’s going on there (source vs. binary package difference?).

I must have had something cached locally when I tested, thanks for the catch on this. Not knowing what else we will encounter between a source build on 24.05 vs on master, I am going to just revert to the deb-based packaging that we were doing with armcord/legcord already on 24.05 and let it be retired when 24.05 goes out of support.
