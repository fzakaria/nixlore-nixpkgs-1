From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stardew Valley doesn't open in Heroic Launcher
Date: Mon, 15 Jul 2024 06:20:42 +0000
Message-ID: <327153.c2227772390@nixpkgs.nixlore.dev>
In-Reply-To: <327153@nixpkgs.nixlore.dev>
References: <327153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327153#issuecomment-2227772390
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That turns out not to be the case here.  I happen to own the GOG version of this game, so I was able to test this.  It complains about missing ICU; once I added that to the Heroic FHS environment, it launched just fine.  Will submit a PR.
