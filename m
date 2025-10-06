From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic doesn't break stale locks
Date: Mon, 06 Oct 2025 12:09:36 +0000
Message-ID: <267690.c3371326889@nixpkgs.nixlore.dev>
In-Reply-To: <267690@nixpkgs.nixlore.dev>
References: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690#issuecomment-3371326889
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My restic backups break every now and then because stale lock files are around, perhaps from an unexpected container/VM reboot.

Other restic processs are no problem because in NixOS restic is run in dedicated systemd services.
