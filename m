From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg: fails to lauch portals on niri wm
Date: Sun, 07 Dec 2025 13:36:46 +0000
Message-ID: <391489.c3622063977@nixpkgs.nixlore.dev>
In-Reply-To: <391489@nixpkgs.nixlore.dev>
References: <391489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391489#issuecomment-3622063977
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching from lightdm to greetd did the trick for me, including properly starting nextcloud and swww and whatnot. ([config](https://github.com/jcaesar/njx/commit/29d32c89f6ff36da922cae465ae64f75b5337ce7).) It also fixed other weird issues like fcitx starting too early, which was breaking my IMEs.
