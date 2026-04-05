From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Sun, 05 Apr 2026 20:20:44 +0000
Message-ID: <291051.c4189470200@nixpkgs.nixlore.dev>
In-Reply-To: <291051@nixpkgs.nixlore.dev>
References: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051#issuecomment-4189470200
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With electron 38 this becomes unnecessary, as packages should no longer use `NIXOS_OZONE_WL`.

Applications are notoriously slow in upgrading their Electron version.
Also, what exactly does Electron 38 change? Does it try to enable Ozone, the highest Wayland IME, and other Wayland features at best effort?
