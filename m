From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eg25-manager: init at 0.4.6
Date: Sat, 27 Jul 2024 09:01:22 +0000
Message-ID: <330260.c2254083134@nixpkgs.nixlore.dev>
In-Reply-To: <330260@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260#issuecomment-2254083134
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with moving this out of Mobile NixOS, but I wonder whether Nixpkgs or `nixos-hardware` is more appropriate for this. I am not advocating either way. What is the precedent?

I think `nixos-hardware` is more for firmware, kernel forks, device-specific kernel parameters, kernel modules, CPU microcode and similar tweaks. There doesn't seem to be much precedent for adding entirely new packages to `nixos-hardware`, so I would prefer Nixpkgs itself for this.
