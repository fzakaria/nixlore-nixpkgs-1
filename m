From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Tue, 19 Mar 2024 22:20:30 +0000
Message-ID: <297096.c2008253034@nixpkgs.nixlore.dev>
In-Reply-To: <297096@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#issuecomment-2008253034
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see icons in both `$out/share/icons/hicolor/128x128/apps/gdlauncher-carbon.png` and 512x512 and I can open both in feh so I'm not really sure what the issue is there.

In my package, the icon was installed in `$out/share/pixmaps/gdlauncher-carbon.png` so I added a line to install in there in the derivation and it does find the icon after that.
