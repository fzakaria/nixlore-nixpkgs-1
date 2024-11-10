From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sun, 10 Nov 2024 13:11:23 +0000
Message-ID: <347651.c2466730408@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2466730408
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this precisely what you made wayland-wm-env@.service for? Can't I just make the unit After this?

`wayland-wm-env@.service` ~was made to find and launch any compositor by name or ID provided in the specifier.~

Configuring ordering on its specific instance will work, no problem here. It's just not something people usually do.
