From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No options to set permissions on initrd secrets
Date: Thu, 20 Mar 2025 14:45:46 +0000
Message-ID: <391578.c2740718075@nixpkgs.nixlore.dev>
In-Reply-To: <391578@nixpkgs.nixlore.dev>
References: <391578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391578#issuecomment-2740718075
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-networkd.service will also fail to run as root in initrd so that's not an option either.
