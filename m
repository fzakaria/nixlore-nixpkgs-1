From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Wed, 03 Jan 2024 09:25:45 +0000
Message-ID: <270611.c1875065414@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1875065414
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this only needed for systemd stage 1? Why don't we need `/mnt-root` in the overlay's mount options for scripted stage 1? Why don't we need any `boot.initrd.*Commands` to do that `mkdir` for scripted stage 1?
