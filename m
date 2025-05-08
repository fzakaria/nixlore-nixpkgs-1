From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Thu, 08 May 2025 15:25:49 +0000
Message-ID: <404938.c2863452666@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2863452666
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (the way the new rustPlatform does dependencies breaks the current solution to the webrtc-sys dependency)

FYI: in theory, you just have to swap out `$cargoDepsCopy/webrtc-sys-*` to `$cargoDepsCopy/*/webrtc-sys-*` when using my PR.
