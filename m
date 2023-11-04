From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup + FIDO2 + `--fido2-with-client-pin=false`: fails to prompt for unlock at boot
Date: Sat, 04 Nov 2023 22:16:08 +0000
Message-ID: <265367.c1793567664@nixpkgs.nixlore.dev>
In-Reply-To: <265367@nixpkgs.nixlore.dev>
References: <265367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265367#issuecomment-1793567664
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is odd. After testing it numerous times while writing this bug report... I've rebooted several times now and had it flashing, waiting for me (without PIN).

Maybe it's racey?
