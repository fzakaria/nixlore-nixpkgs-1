From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix bcachefs filesystem with symlinks
Date: Mon, 27 Nov 2023 21:38:08 +0000
Message-ID: <268127.c1828657911@nixpkgs.nixlore.dev>
In-Reply-To: <268127@nixpkgs.nixlore.dev>
References: <268127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268127#issuecomment-1828657911
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Did a fix like this also need to be applied to systemd initrd?

Furthermore, it seems really odd to me that being a symlink is the problem? I feel like symlinks should work, and this is a bcachefs bug that needs to be fixed, not a nixos one.
