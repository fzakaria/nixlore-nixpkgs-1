From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Sun, 29 Dec 2024 02:45:16 +0000
Message-ID: <365287.c2564592653@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-2564592653
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems hicolor doesn't provide these icons, and it was trying to use those instead of Papirus Icons, but I was able to fix it by setting my `QT_QPA_PLATFORMTHEME` to `gtk2` or `gtk3`. I'm on Sway.
