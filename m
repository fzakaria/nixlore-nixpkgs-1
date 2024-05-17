From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Fri, 17 May 2024 07:23:12 +0000
Message-ID: <302059.c2116917012@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2116917012
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank & @Mic92 Pinging you since you are the release managers for 24.05 and I think you should be aware of this before releasing Uakari. This seems to be a fundamental issue with the current Nvidia package and the Linux kernel in nixos unstable. I have not tested it in other DMs, but I don't think that this is gnome specific. I will test other kernel versions later today (aka pin nixpkgs to the parent of the commit that introduced simple drm, aka: https://github.com/NixOS/nixpkgs/commit/cb39b353041d3fe32ab4f62ac03bccfb652e137e)
