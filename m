From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Mon, 11 Nov 2024 14:57:03 +0000
Message-ID: <347651.c2468375244@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2468375244
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged the uwsm session file and the wiki instructions in Hyprland. Now we can work on adding it to the Hyprland module.

I've intentionally left out the -uwsm session file when building on Nix, as it does not have full paths and therefore uwsm cannot find the required binaries. We'll use `programs.uwsm.waylandCompositors` instead.
