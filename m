From: "PoSayDone" <PoSayDone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/electron/element-desktop on wayland fails to find libEGL.so
Date: Mon, 20 Nov 2023 09:38:05 +0000
Message-ID: <268490.c1818632198@nixpkgs.nixlore.dev>
In-Reply-To: <268490@nixpkgs.nixlore.dev>
References: <268490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268490#issuecomment-1818632198
X-GitHub-Login: PoSayDone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem occurs when using chromium and obsidian, workaround with passing `LD_LIBRARY_PATH` solves the problem.
