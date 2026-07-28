From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Tue, 28 Jul 2026 13:07:44 +0000
Message-ID: <363724.c5104536295@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-5104536295
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that, too! 💣

And the behavior is interesting: While in the Quick Settings menu the "Mobile Settings" item opens the settings dialog normally, clicking on the `⚙️ Settings` button in the [Extensions](https://apps.gnome.org/it/Extensions/) app ➜ GSConnect ➜ `⋮` seems to _attempt_ to open a dialog (the dock flickers), but ultimately fails.
