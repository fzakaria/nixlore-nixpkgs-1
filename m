From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sat, 26 Apr 2025 13:48:10 +0000
Message-ID: <402031.c2832211884@nixpkgs.nixlore.dev>
In-Reply-To: <402031@nixpkgs.nixlore.dev>
References: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031#issuecomment-2832211884
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed caused by libxkbcommon which itself has not been updated between the two commits. Pinging @primeos and @ttuegel
