From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gi-gtk: fix build on ghc > 9.6
Date: Fri, 09 Aug 2024 04:34:52 +0000
Message-ID: <332093.r2229293232@nixpkgs.nixlore.dev>
In-Reply-To: <332093@nixpkgs.nixlore.dev>
References: <332093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332093#pullrequestreview-2229293232
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks right, thanks.

I'm not sure what the threshold is for adding a function to `haskellLib`, but maybe `disableParallelBuilding` could be added, since it's now used in multiple files.

Reviewed-by: rvl <rvl@users.noreply.github.com>
