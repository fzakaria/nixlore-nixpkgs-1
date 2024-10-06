From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Sun, 06 Oct 2024 15:26:24 +0000
Message-ID: <345899.c2395478559@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2395478559
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the reason I'm doing this change is to resolve the error I pasted above which occurs when having an nspawn container with its onw Nix store inside and activating a new system configuration in that.

For that problem, there's a fix and just because we should probably remove the entire specialFilesystems part (or even all of non-systemd initrd - which I agree with fwiw), it's still worth fixing problems for as long as it exists.
