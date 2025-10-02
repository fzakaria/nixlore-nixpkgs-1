From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: don't recurse into /etc to cleanup symlinks
Date: Thu, 02 Oct 2025 09:12:41 +0000
Message-ID: <314192.c3360050210@nixpkgs.nixlore.dev>
In-Reply-To: <314192@nixpkgs.nixlore.dev>
References: <314192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314192#issuecomment-3360050210
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fred21O4 I'm sorry that this PR didn't get any feedback.

Have you looked into the newer implementation for setting up /etc using an overlayfs? This might be of interest to you as it does the majority of the work at build time instead of at activation time, thereby making activation faster.
