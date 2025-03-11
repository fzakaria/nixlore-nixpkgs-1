From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split zfs-import-* services into import and key load
Date: Tue, 11 Mar 2025 06:31:23 +0000
Message-ID: <388354.c2712824213@nixpkgs.nixlore.dev>
In-Reply-To: <388354@nixpkgs.nixlore.dev>
References: <388354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388354#issuecomment-2712824213
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I forgot to even mention that if the goal is just TPM2 unlocking, then systemd-credentials with TPM2 binding is a great option I'd like to better integrate with NixOS's ZFS module.
