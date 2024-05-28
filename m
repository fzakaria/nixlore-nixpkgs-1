From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Tue, 28 May 2024 18:08:09 +0000
Message-ID: <315286.r2083517771@nixpkgs.nixlore.dev>
In-Reply-To: <315286@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#pullrequestreview-2083517771
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me; left a few notes about cosmetic stuff:

re: whether or not to accept this change: I'll defer to the other `llvmPackages` maintainers and @paparodeo. I'm personally a little wary of keeping around codepaths that we aren't actively using.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
