From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Plasma6 Screenshare Portal is not avalible on KDE for wayland (and other applications)
Date: Fri, 23 May 2025 17:56:23 +0000
Message-ID: <407809.c2905361327@nixpkgs.nixlore.dev>
In-Reply-To: <407809@nixpkgs.nixlore.dev>
References: <407809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407809#issuecomment-2905361327
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also suffering from the same problem on nixos-unstable, in my case tough, everything works correctly in 24.11 and by default I have both the kde and gtk portals running.

Using nixos-unstable instead on the `xdg-desktop-portal` is automatically started and it just outputs a very cryptic error: `Realtime error: Could not get pidns: Could not fstatat ns/pid: Not a directory` and neither the gtk or kde portal are started
