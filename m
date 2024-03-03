From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the update-lingering activation script to not fail when a user is removed
Date: Sun, 03 Mar 2024 15:34:12 +0000
Message-ID: <292847.c1975199155@nixpkgs.nixlore.dev>
In-Reply-To: <292847@nixpkgs.nixlore.dev>
References: <292847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292847#issuecomment-1975199155
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I haven't tested this but the logic seems good now.

@jwillikers Could you please squash the commits and update the commit message to follow [nixpkgs convetions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)?

@aanderse since you reported having issues with the previous behaviour, could you please review and test this PR?
