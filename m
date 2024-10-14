From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam(?)
Date: Mon, 14 Oct 2024 21:20:16 +0000
Message-ID: <348369.c2412362518@nixpkgs.nixlore.dev>
In-Reply-To: <348369@nixpkgs.nixlore.dev>
References: <348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348369#issuecomment-2412362518
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>nixos-hardware is a repo of set of modules designed for specific hardwares. The modules themselves may import pixmap in your hardware.graphics, even if you explicitly did not do so in your configuration.

yes, that's what I meant, I just wouldn't expect this to occur in nixos-hardware
