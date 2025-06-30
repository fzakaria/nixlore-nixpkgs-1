From: "lhanson" <lhanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Mon, 30 Jun 2025 20:14:17 +0000
Message-ID: <393113.c3020556939@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-3020556939
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that running either using Gnome on Xorg or through the command "env -u WAYLAND_DISPLAY Rack" immediately solved my issue (for Rack 2.6.0).

This also works for me, I'm running sway.
