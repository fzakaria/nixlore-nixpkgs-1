From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.wireless: wpa_supplicant.service crash when empty device list are passed
Date: Wed, 11 Jun 2025 12:49:06 +0000
Message-ID: <415837.c2962561353@nixpkgs.nixlore.dev>
In-Reply-To: <415837@nixpkgs.nixlore.dev>
References: <415837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415837#issuecomment-2962561353
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you did not define any network, extra configuration nor enabled the control socket. So, even if the service would start, it would do nothing at all.
