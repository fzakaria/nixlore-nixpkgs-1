From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: switch to maintained fork, 3.26 -> 4.2.12
Date: Sun, 30 Mar 2025 16:08:42 +0000
Message-ID: <391097.c2764629077@nixpkgs.nixlore.dev>
In-Reply-To: <391097@nixpkgs.nixlore.dev>
References: <391097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391097#issuecomment-2764629077
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a patch.

Now even after removing the geodata files from `~/.config/nekoray` it will not prompt you to download them, because it will look for them relative to the nekoray binary.
