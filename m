From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qadwaitadecorations doesn't work under Sway
Date: Thu, 04 Jul 2024 14:20:22 +0000
Message-ID: <324525.c2209114478@nixpkgs.nixlore.dev>
In-Reply-To: <324525@nixpkgs.nixlore.dev>
References: <324525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324525#issuecomment-2209114478
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plugin is loaded, theme applied

To my understanding,
- The theme adwaita-qt was deprecated without an official successor
- QAdwaitaDecorations is a successor to QGnomePlatform, but only a window decoration style without affecting Qt themes

I'm not familiar with Sway, and have no idea if window decorations are even applicable on Sway. If you're looking for an adwaita-like *theme* for Qt, QAdwaitaDecorations is probably not what you're looking for.
