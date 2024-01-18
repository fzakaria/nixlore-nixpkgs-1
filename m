From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-initrd: LUKS passwords are not re-used when entered incorrectly once
Date: Thu, 18 Jan 2024 06:16:12 +0000
Message-ID: <280785.c1897869371@nixpkgs.nixlore.dev>
In-Reply-To: <280785@nixpkgs.nixlore.dev>
References: <280785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280785#issuecomment-1897869371
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is controlled by `systemd-cryptsetup`, so this should be an upstream systemd issue, I think
