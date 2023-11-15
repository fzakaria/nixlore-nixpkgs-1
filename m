From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-proxy-virtwl: unstable-2023-10-27 -> unstable-2023-11-28
Date: Wed, 15 Nov 2023 12:26:33 +0000
Message-ID: <267657.c1812449358@nixpkgs.nixlore.dev>
In-Reply-To: <267657@nixpkgs.nixlore.dev>
References: <267657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267657#issuecomment-1812449358
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proxy needs to be updated at the same time as crosvm because the protocol change isn't backwards or forwards compatible. So if Nix still has the old crosvm then updating the proxy will break things. However, if crosvm has already updated to the new protocol then pasting is already broken and this should fix it.
