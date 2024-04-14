From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 15:12:28 +0000
Message-ID: <278284.c2054093376@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2054093376
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro I do not think `nixos-generate-config` is able to detect and set the correct nixos-hardware profile (at least I did not see it documented in nixos-hardware or elsewhere).
As per the [nixos-hardware README](https://github.com/NixOS/nixos-hardware/blob/master/README.md), you need to add the channel (or input for flakes), and import the correct profile.
