From: "ssoouurrggrraappeess" <ssoouurrggrraappeess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: Cursor appears double while stationary and/or hovering over certain UI elements
Date: Fri, 04 Jul 2025 22:30:32 +0000
Message-ID: <420053.c3037327965@nixpkgs.nixlore.dev>
In-Reply-To: <420053@nixpkgs.nixlore.dev>
References: <420053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420053#issuecomment-3037327965
X-GitHub-Login: ssoouurrggrraappeess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was in just about everything. However, I was able to solve the problem thanks to the help of a user on the NixOS forum (https://discourse.nixos.org/t/cursor-appears-double-gnome-wayland-on-two-monitors-of-different-resolution/66041). Seems like it was just a bug in the kernel, as it was reported by other users on other distributions on other desktop environments. I simply switched to a newer kernel than the default in unstable and it worked
