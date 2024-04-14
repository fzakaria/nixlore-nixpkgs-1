From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 10:23:41 +0000
Message-ID: <278284.c2053998738@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2053998738
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case @nicomem there should be fixes that should land in nixpkgs-hardware to detect AMD GPU and automatically add the rocm package so that the runtime be available ?
