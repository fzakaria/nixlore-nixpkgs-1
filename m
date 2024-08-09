From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArmTrustedFirmwareRK3588: Don't include unused HDCP blob
Date: Fri, 09 Aug 2024 02:51:13 +0000
Message-ID: <333326.c2277046307@nixpkgs.nixlore.dev>
In-Reply-To: <333326@nixpkgs.nixlore.dev>
References: <333326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333326#issuecomment-2277046307
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't do this. HDCP on RK3588 is necessary. Not in use right now but will be once the platform is fully upstreamed (thank you Collabora). Here's their tracker: https://gitlab.collabora.com/hardware-enablement/rockchip-3588/linux/-/issues/4
