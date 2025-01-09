From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: can't get wifi up and running on RPI4
Date: Thu, 09 Jan 2025 17:56:22 +0000
Message-ID: <361239.c2580931983@nixpkgs.nixlore.dev>
In-Reply-To: <361239@nixpkgs.nixlore.dev>
References: <361239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361239#issuecomment-2580931983
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brianmay thanks for this tip! has resolved a driver crash for me at least - though I don't know why.
The `psk = ` format is suggested in the manual:
https://nixos.org/manual/nixos/stable/#sec-wireless

I still get the
`brcmfmac: brcmf_set_channel: set chanspec: 0xXXXX fail, reason -52` messages though and WiFi doesn't work.
So... not sure what's actually the issue :shrug:
