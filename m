From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Wed, 15 Jan 2025 17:55:59 +0000
Message-ID: <373290.c2593595911@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-2593595911
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All sorted! I needed `wayland.windowManager.sway.systemd.variables = [ "--all"]` in my hm config :-) sorry for the hassle!
