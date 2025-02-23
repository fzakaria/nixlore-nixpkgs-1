From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Failed to load steamui.so
Date: Sun, 23 Feb 2025 23:34:53 +0000
Message-ID: <384622.c2677182465@nixpkgs.nixlore.dev>
In-Reply-To: <384622@nixpkgs.nixlore.dev>
References: <384622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384622#issuecomment-2677182465
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came here to file an issue on exactly the same issue. Switched back a generation, everything works. Flatpak Steam works as well. 

Did a forced client update with `steam -forcesteamupdate -forcepackagedownload -exitsteam` even though I didn't think that was the issue. Also tried starting fresh with a new `~/.local/share/Steam` when that didn't work, but no success. 

Very weird.
