From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Sun, 10 Mar 2024 01:53:12 +0000
Message-ID: <293586.c1987039813@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1987039813
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu What kernel are you using? I don't think there's any nixos kernel that does `CONFIG_EFIVAR_FS=y`, but that *would* be one explanation.
