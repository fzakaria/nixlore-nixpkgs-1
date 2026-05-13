From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal crash after execution
Date: Wed, 13 May 2026 15:16:52 +0000
Message-ID: <336434.c4442513430@nixpkgs.nixlore.dev>
In-Reply-To: <336434@nixpkgs.nixlore.dev>
References: <336434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336434#issuecomment-4442513430
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a fork (openwarp 0.2026.05.13.1008) and see a similar crash.

The crashing version: https://github.com/ttimasdf/nixos-config/blob/c56efd0866f71d3a7f6ca50d69847bc5dc5de70f/packages/openwarp/default.nix

the interesting thing is, the crash did not happen before I update the version.

The old version that works well: https://github.com/ttimasdf/nixos-config/blob/7de83670151305092a2e609022ef91c8c4590854/packages/openwarp/default.nix
