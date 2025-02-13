From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Thu, 13 Feb 2025 22:03:27 +0000
Message-ID: <352399.c2657804746@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-2657804746
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, upstream is now hard failing on incompatible versions during configure. 

https://github.com/openzfs/zfs/commit/410287f7f838d967fb8546c524ca3fccad1ea9bc
