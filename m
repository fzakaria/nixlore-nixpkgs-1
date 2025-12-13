From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux: X-mount.subdir option causing errors in stage-1 and systemd-remount-fs
Date: Sat, 13 Dec 2025 02:37:56 +0000
Message-ID: <414402.c3648782202@nixpkgs.nixlore.dev>
In-Reply-To: <414402@nixpkgs.nixlore.dev>
References: <414402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414402#issuecomment-3648782202
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is resolved now. I’ve been mounting a bcachefs impermanence setup with X-mount.subdir subvolumes on nixos-unstable.
