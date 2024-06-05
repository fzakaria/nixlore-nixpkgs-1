From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Wed, 05 Jun 2024 08:54:17 +0000
Message-ID: <317282.c2149250899@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2149250899
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried with `nixos-rebuild build-vm` with my system config and the kanata service works fine there. I have no idea what’s going on. :shrug: 

I’ll just switch to keyd which works fine.
