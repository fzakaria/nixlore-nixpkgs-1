From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Mon, 23 Jun 2025 06:18:37 +0000
Message-ID: <384127.c2995073608@nixpkgs.nixlore.dev>
In-Reply-To: <384127@nixpkgs.nixlore.dev>
References: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127#issuecomment-2995073608
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I was researching why `.tree-diff` failed on Hydra.  Why did you reenable tests for it?  It linked to upstream issue that hasn't been resolved, so why are we doing this dance again?
