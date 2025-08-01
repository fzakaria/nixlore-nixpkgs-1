From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 01 Aug 2025 04:58:22 +0000
Message-ID: <291750.c3142175626@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-3142175626
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #429845 done, I think we're ready to get this one done now. We plan to switch systemd initrd on by default in the near future, so this PR simply prepares for that by adding support for systemd initrd, rather than switching the ISO to using it directly.

Also, I've decided not to try and support the `findiso=` feature, as we're going to lose that feature when we switch off grub anyway.
