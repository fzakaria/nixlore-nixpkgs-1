From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:59:36 +0000
Message-ID: <292333.c1971205439@nixpkgs.nixlore.dev>
In-Reply-To: <292333@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#issuecomment-1971205439
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the program fails to start on my end. `strace` indicates that it can't find the applicable socket:

I'm testing it here with a simple `nix run .#lan-mouse` and with `nix build .#lan-mouse` over two systems running latst `nixos-unstable`. Is that in a service?

**EDIT**: Maybe it was the lack of GIO due to not being used `wrapGAppsHook` (at that point).
