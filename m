From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {overlayed,veloren,weylus,rustdesk-server,xplorer,doctave}: don't vendor Cargo.lock
Date: Thu, 15 May 2025 06:13:18 +0000
Message-ID: <407192.c2882680145@nixpkgs.nixlore.dev>
In-Reply-To: <407192@nixpkgs.nixlore.dev>
References: <407192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407192#issuecomment-2882680145
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's not identical, but `cargoPatches` works with fetchCargoVendor, so it should be fine.
