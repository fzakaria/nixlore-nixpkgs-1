From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R: 4.3.3 -> 4.4.0
Date: Fri, 03 May 2024 16:02:46 +0000
Message-ID: <306933.c2093302141@nixpkgs.nixlore.dev>
In-Reply-To: <306933@nixpkgs.nixlore.dev>
References: <306933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306933#issuecomment-2093302141
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping the security flag, the vulnerability has been taken care of in #308781. The PR likely needs to be rebased because the patch that was added will not be applicable on top of 4.4.0 since it already includes it.
> 
> Also this should probably wait the 24.05 branch-off before being merged, breaking change are currently restricted.

Thanks, rebased and removed patch.
