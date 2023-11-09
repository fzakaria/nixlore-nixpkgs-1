From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium does not show file dialogs under Sway
Date: Thu, 09 Nov 2023 14:27:46 +0000
Message-ID: <262286.c1803935669@nixpkgs.nixlore.dev>
In-Reply-To: <262286@nixpkgs.nixlore.dev>
References: <262286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262286#issuecomment-1803935669
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapperFeatures.gtk = true;` does not fix the issue for me. Do you have `xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ] ;` ?
