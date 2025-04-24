From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Thu, 24 Apr 2025 07:38:00 +0000
Message-ID: <375330.r2790066284@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#pullrequestreview-2790066284
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think traditionally we have solved these issues by setting the appropriate defaults in the expressions impacted by it, e.g. compare all the `isGNU` things everywhere. Can't tell (yet) whether this offers an advantage here, though.
