From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprpolkitagent: authentication dialog does not open
Date: Thu, 13 Feb 2025 15:56:36 +0000
Message-ID: <381785.c2657043206@nixpkgs.nixlore.dev>
In-Reply-To: <381785@nixpkgs.nixlore.dev>
References: <381785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381785#issuecomment-2657043206
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running it in my config  without issue: `"${lib.getExe' pkgs.systemd "systemctl"} --user start hyprpolkitagent"`

EDIT: Since I use uwsm, tried the other method and it worked, as well.
