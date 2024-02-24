From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Sat, 24 Feb 2024 03:00:24 +0000
Message-ID: <277255.c1962228714@nixpkgs.nixlore.dev>
In-Reply-To: <277255@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1962228714
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I believe I have fixed those last two issues.

The executable bit is now set on only the `OutFox` executable itself.
There is now a .desktop file which I have tested that successfully launches the program from the start menu (unfortunately without an icon, as one is not included in the source).
