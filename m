From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 22:43:30 +0000
Message-ID: <269401.c1824975476@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1824975476
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it with systemd - it can neither mount `UUID=...` (probably because it uses `bcachefs-tools` which doesn't detect all 3 devices) nor `/dev/...:/dev/...` (for obvious reasons of there not being such a device). If it's a bcachefs-tools issue, I'll dig into its code.
