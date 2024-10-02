From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 19:33:46 +0000
Message-ID: <345841.c2389529046@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#issuecomment-2389529046
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also feel that this isn't the right fix. I just checked and my compositor runs `systemctl --user import-environment` on startup to pull things into the user environment before launching its systemd service.

Maybe there's an issue with how your compositor is being launched?
