From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Fri, 08 Dec 2023 17:52:19 +0000
Message-ID: <268618.c1847592026@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1847592026
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva Yes, go ahead and push to this PR. What's strange is I did have a fix to fix the unlinked shared libraries in `libcamhal.so` but I wasn't getting video from `gst-launch-1.0` using either `waylandsink` or `ximagesink`. I'll give your branch a shot now.
