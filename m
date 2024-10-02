From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: adding xdg-desktop-portal-gtk conflicts with GNOME's implementation
Date: Wed, 02 Oct 2024 16:43:08 +0000
Message-ID: <345733.c2389131102@nixpkgs.nixlore.dev>
In-Reply-To: <345733@nixpkgs.nixlore.dev>
References: <345733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345733#issuecomment-2389131102
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason I added the `.package` option was for GNOME/Cinnamon/Deepin, all of which override the default `xdg-desktop-portal-gtk` derivation
