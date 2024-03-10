From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Sun, 10 Mar 2024 02:00:27 +0000
Message-ID: <293586.c1987040888@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1987040888
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From taking a look at misuzu's profile I believe we're both using cachyos kernel from nyx which does `CONFIG_EFIVAR_FS=y` 🤧
but at the same point I don't think this kernel supports aarch64?
