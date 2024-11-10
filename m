From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sun, 10 Nov 2024 22:14:23 +0000
Message-ID: <347651.c2466956973@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2466956973
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `wayland-wm-env@.service` was made to find and launch any compositor by name or ID provided in the specifier.

Sorry, I don't follow. Could you elaborate?

(I meant `wayland-wm-env@Hyprland.service` btw, I know how the systemd templating works.)
