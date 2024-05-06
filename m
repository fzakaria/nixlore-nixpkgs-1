From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Mon, 06 May 2024 09:33:30 +0000
Message-ID: <305999.c2095560437@nixpkgs.nixlore.dev>
In-Reply-To: <305999@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#issuecomment-2095560437
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msanft The comments, option values, etc. should probably say “dm-verity” rather than just “verity,” as there's another filesystem integrity feature in Linux called “fs-verity”... and I've been working on integrating that, at least within my config repo

(my goal being to extend the guarantees from Secure Boop to the whole system environment, and have the fs-verity root metadata be part of boot measurement... which your PR also achieves, fs- and dm-verity just have different tradeoffs)
