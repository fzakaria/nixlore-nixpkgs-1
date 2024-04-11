From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "Unwrap python scripts when building an environment"
Date: Thu, 11 Apr 2024 15:25:31 +0000
Message-ID: <302385.c2049958192@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385#issuecomment-2049958192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going on the recommendation of @FRidh 

> We should revert the changes, make fixes where needed, create a separate test job, reiterate when needed, and then submit again to staging.

I'm going to merge this into staging. There's not currently a staging-next job open to expedite this, so the only other option would be to merge to master... or take more time for a more complete solution (which I think would be better tackled in a separate jobset in a separate PR).
