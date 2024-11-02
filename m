From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Sat, 02 Nov 2024 18:26:22 +0000
Message-ID: <352359.c2453085606@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#issuecomment-2453085606
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LIBGL_ALWAYS_SOFTWARE=1 WEBKIT_DISABLE_DMABUF_RENDERER=1 QT_QPA_PLATFORM=xcb nix run .#telegram-desktop`
![](https://github.com/user-attachments/assets/133b22a2-b6a2-4a10-beb8-76650b8e8bd5)
Perhaps I need first two env vars due to mixing master's mesa with unstable system
