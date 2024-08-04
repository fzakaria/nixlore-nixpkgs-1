From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: simplify updateScript
Date: Sun, 04 Aug 2024 20:38:32 +0000
Message-ID: <329752.c2267661864@nixpkgs.nixlore.dev>
In-Reply-To: <329752@nixpkgs.nixlore.dev>
References: <329752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329752#issuecomment-2267661864
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Cold you please revert the update script?
The old one should work, as it's inspired from the other one I wrote for `miru`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mi/miru/update.sh

Miru's one seems to work through r-ryantm:
#331935
