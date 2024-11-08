From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Fri, 08 Nov 2024 06:40:36 +0000
Message-ID: <291051.c2463892019@nixpkgs.nixlore.dev>
In-Reply-To: <291051@nixpkgs.nixlore.dev>
References: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051#issuecomment-2463892019
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I'm most curious about, what is the difference between exporting this session variable vs `ELECTRON_OZONE_PLATFORM_HINT = auto;`

It seems that `ELECTRON_OZONE_PLATFORM_HINT = auto;` is just another way of setting `--ozone-platform-hint=auto` which is what NixOS does when setting `NIXOS_OZONE_WL` (see https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+--ozone-platform-hint&type=code, which shows that both `NIXOS_OZONE_WL` and `WAYLAND_DISPLAY` need to be set).
