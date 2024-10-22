From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: use 'immich' as syslog identifier
Date: Tue, 22 Oct 2024 22:27:03 +0000
Message-ID: <350551.c2430431855@nixpkgs.nixlore.dev>
In-Reply-To: <350551@nixpkgs.nixlore.dev>
References: <350551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350551#issuecomment-2430431855
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on my server: `journalctl -b0 -r -u immich-server` now shows "immich" instead of "server".
