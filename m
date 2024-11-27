From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PACKAGENAME
Date: Wed, 27 Nov 2024 19:02:35 +0000
Message-ID: <359584.c2504601026@nixpkgs.nixlore.dev>
In-Reply-To: <359584@nixpkgs.nixlore.dev>
References: <359584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359584#issuecomment-2504601026
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert on NixOS related failures, so I can't help a lot.

Is it on purpose that gen 171,172,173 has a lower linux kernel version?
Maybe you added something that overrides it (perhaps from nixos-hardware)?

Have you lost the working config?
If you have version control over your configs, you might be able to do some diff-ing.
