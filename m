From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` behaviour should be consistent when installing the bootloader fails
Date: Tue, 23 Apr 2024 00:33:11 +0000
Message-ID: <286552.c2071173512@nixpkgs.nixlore.dev>
In-Reply-To: <286552@nixpkgs.nixlore.dev>
References: <286552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286552#issuecomment-2071173512
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add a note that assuming ownership of the default fallback location is likely undesirable "spec-wise", though also somewhat understandable pragmatically.

(This ownership of the default fallback location is a `systemd-boot` issue. Likely an upstream one. And isn't the point of resolving this discussion...)
