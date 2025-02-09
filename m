From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Sun, 09 Feb 2025 17:52:42 +0000
Message-ID: <372528.c2646437182@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2646437182
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the source package to https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser and removed some dependencies. I've tested the package with the new changes, and it seems to work.

FYI, if you try `GTK_USE_PORTAL=1 zenity --file-selection`, it might not work—I'm not sure why. However, trying a file picker in a browser works as intended.
