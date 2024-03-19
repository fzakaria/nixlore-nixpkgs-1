From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Tue, 19 Mar 2024 21:08:37 +0000
Message-ID: <297096.c2008139390@nixpkgs.nixlore.dev>
In-Reply-To: <297096@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#issuecomment-2008139390
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon running GDL, it returns: `cannot execute /nix/store/lcvhr3s23c2i53ackxh8c39lggcfs0mq-gdlauncher-carbon-2.0.1/share/gdlauncher-carbon/resources/binaries/core_module: You are trying to run an unpatched binary on nixos, but you have not configured NIX_LD or NIX_LD_x86_64-linux. See https://github.com/Mic92/nix-ld for more details`
The icon is also not used.
Seems like something is up. My personal package works fine however.
