From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: 0.3.22 -> 0.3.23
Date: Sun, 09 Mar 2025 00:45:39 +0000
Message-ID: <387713.c2708591148@nixpkgs.nixlore.dev>
In-Reply-To: <387713@nixpkgs.nixlore.dev>
References: <387713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387713#issuecomment-2708591148
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge please. I believe this breaks using the tool with hyprland in pure mode. Which is obviously not good. You will not be able to source the file anymore as it is not a valid hyprland file anymore. Therefore you would need to use: `monitor = [ (builtins.readFile ~/.config/hypr/workspaces.conf) ];`

This is obviously not pure and is not great. I already made a ticket at the source and will try to get it reverted.
