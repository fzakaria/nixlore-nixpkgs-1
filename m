From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 11:21:21 +0000
Message-ID: <278284.c2054015382@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2054015382
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`options.hardware.amdgpu.opencl` is defined and set with `default = true` at the top of the file, so it should work by default just by using the appropriate nixos-hardware profile.

In my opinion, the issue is only a runtime configuration one (even if something was done to the package, I think the driver would still need to be properly configured for it to work), so I also agree that this issue could be closed.
