From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappy: 1.2.1 -> 1.2.2
Date: Sat, 10 May 2025 08:29:04 +0000
Message-ID: <394132.c2868630618@nixpkgs.nixlore.dev>
In-Reply-To: <394132@nixpkgs.nixlore.dev>
References: <394132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394132#issuecomment-2868630618
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow this broke `arrow-cpp`: https://hydra.nixos.org/build/296807834/nixlog/2/tail

I don't know why this happens (just tested a revert of this PR), but since we're stabilizing for 25.05 right now and I see nothing urgent in this NEWS, and it's not too huge a rebuild, perhaps we should simply revert for 25.05?

/cc the staging-next PR #404858
