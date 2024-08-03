From: "philpax" <philpax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium does not show file dialogs under Sway
Date: Sat, 03 Aug 2024 18:27:28 +0000
Message-ID: <262286.c2267094953@nixpkgs.nixlore.dev>
In-Reply-To: <262286@nixpkgs.nixlore.dev>
References: <262286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262286#issuecomment-2267094953
X-GitHub-Login: philpax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used your `overlays` workaround to solve this issue for myself. Thank you for putting it forward!

I can confirm that having `wrapperFeatures.gtk = true` and `extraPortals = [ pkgs.xdg-desktop-portal-gtk ]` does not resolve this by default.
