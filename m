From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.10.1 -> 1.11.0
Date: Sun, 28 Jan 2024 13:43:24 +0000
Message-ID: <279749.c1913601288@nixpkgs.nixlore.dev>
In-Reply-To: <279749@nixpkgs.nixlore.dev>
References: <279749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279749#issuecomment-1913601288
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 it looks like when launching a game via steam, it still runs on a different wineserver (or rather, windows IPC doesn't work) than launching over `protontricks-launch`, which breaks Mod Organizer 2's `nxm://` protocol even if you manually set up a handler to call `nxmhandler.exe` via protontricks-launch.
