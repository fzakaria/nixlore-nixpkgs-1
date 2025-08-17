From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No options to set permissions on initrd secrets
Date: Sun, 17 Aug 2025 15:37:36 +0000
Message-ID: <391578.c3194462467@nixpkgs.nixlore.dev>
In-Reply-To: <391578@nixpkgs.nixlore.dev>
References: <391578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391578#issuecomment-3194462467
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also having this issue. My current workaround is to setup a systemd service in initrd that sets the permission before systemd-networkd starts
