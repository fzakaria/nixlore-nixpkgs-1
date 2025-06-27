From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: intermittent suspend resume failure on proprietary drivers due to systemd freezing
Date: Fri, 27 Jun 2025 17:04:11 +0000
Message-ID: <371058.c3013796446@nixpkgs.nixlore.dev>
In-Reply-To: <371058@nixpkgs.nixlore.dev>
References: <371058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371058#issuecomment-3013796446
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a regression in 25.05, at least for me. I've also tried setting `SYSTEMD_SLEEP_FREEZE_USER_SESSIONS` as described above, to no avail.

This is *with* NVIDIA's power management enabled.

I also tried switching to the OSS drivers with no luck.
