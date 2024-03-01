From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qemu-vm.nix refactoring
Date: Fri, 01 Mar 2024 23:26:54 +0000
Message-ID: <290730.c1974066807@nixpkgs.nixlore.dev>
In-Reply-To: <290730@nixpkgs.nixlore.dev>
References: <290730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290730#issuecomment-1974066807
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, just need more rationale on the fsck the ESP, etc.

Added some more context to the commit message. It boils down to there being no good reason to no fsck it and thus we should stick with the default.
