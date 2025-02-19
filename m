From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Wed, 19 Feb 2025 05:17:39 +0000
Message-ID: <352399.c2667531672@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-2667531672
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only thing that changes is that now this needs to set `--enable-linux-experimental` for zfs_unstable? Or I guess whenever `kernelMaxBuildableMajorMinor != kernelMaxSupportedMajorMinor`, or something else? I don’t think it changes wanting these changes in general, since it does make testing the Nix-side compat specification of `meta.broken` any easier (as far as I can tell anyway). Does that match your thinking?
