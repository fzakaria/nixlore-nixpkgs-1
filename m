From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Fri, 29 Dec 2023 00:20:22 +0000
Message-ID: <271067.c1871640928@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1871640928
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think so, the change to not include `--boot` fixes the one issue that I encountered and I've been running my main system with this patch for several weeks now.

Maybe good to cherry-pick the nixos test onto this branch to avoid regressions.
