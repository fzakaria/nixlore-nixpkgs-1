From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: xdg-open not working
Date: Thu, 06 Feb 2025 18:22:39 +0000
Message-ID: <379873.c2640674855@nixpkgs.nixlore.dev>
In-Reply-To: <379873@nixpkgs.nixlore.dev>
References: <379873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379873#issuecomment-2640674855
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the portal services started?

xdg-desktop-portal.service and xdg-desktop-portal-hyprland are both started.

> Also, are you using the finnicky [xdgOpenUsePortal](https://search.nixos.org/options?channel=24.11&show=xdg.portal.xdgOpenUsePortal&from=0&size=50&sort=relevance&type=packages&query=xdg.portal.)?

Yes, but disabling it doesn't help
