From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Tue, 04 Jun 2024 20:35:27 +0000
Message-ID: <316396.c2148373026@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2148373026
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My auxiliary HD with encrypted bcachefs fails to boot after the systemd 255.4 to 255.6, I don't know if it is the root cause. 

Jun 04 17:09:56 localhost systemd-cryptsetup[261]: Device contains ambiguous signatures, cannot auto-recover LUKS2.
Jun 04 17:09:56 localhost systemd-cryptsetup[261]: Please run "cryptsetup repair" for recovery.
Jun 04 17:09:56 localhost systemd-cryptsetup[261]: Failed to load LUKS superblock on device /dev/disk/by-uuid/********-****-****-****-************: Invalid argument
