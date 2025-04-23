From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Wed, 23 Apr 2025 09:26:03 +0000
Message-ID: <399714.c2823653571@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2823653571
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@quyse That falls inside my bisection range, so the suspected commit makes sense to me (side note: I envy you for your hardware, I've been getting about one step every day or so!). ~I'll skip ahead and see what happens if I revert the binutils change for wine-stable and wine-staging on current master.~
