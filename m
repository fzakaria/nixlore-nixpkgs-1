From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Mon, 07 Apr 2025 11:18:10 +0000
Message-ID: <367769.c2782973851@nixpkgs.nixlore.dev>
In-Reply-To: <367769@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#issuecomment-2782973851
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are you using nvidia-container-toolkit from this PR or current nixos-unstable?
> 
> It should work on the regular NixOS channels, not using this PR to run that example.

Interesting maybe due to `hardware.nvidia.datacenter.enable = true`, I have to use for a V100S.
