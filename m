From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArmTrustedFirmwareRK3588: Don't include unused HDCP blob
Date: Fri, 09 Aug 2024 15:37:38 +0000
Message-ID: <333326.c2278226275@nixpkgs.nixlore.dev>
In-Reply-To: <333326@nixpkgs.nixlore.dev>
References: <333326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333326#issuecomment-2278226275
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah wait, you're right, this flag only concerns the RK3399. My bad. In which case, LGTM!

https://github.com/NixOS/nixpkgs/blob/bb0a925a767b247a473adcbf8ebcbf0262ccb5ee/pkgs/misc/arm-trusted-firmware/remove-hdcp-blob.patch#L1-L4
