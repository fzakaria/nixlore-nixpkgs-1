From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Thu, 11 Sep 2025 10:20:09 +0000
Message-ID: <395160.c3279752592@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3279752592
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going forward i would try to enhance #342330 and try to make it a superset of this function. I am not sure how both compare in performance (they need to be kind of comparable first) should we take a look at the stats and continue the discussion in the other PR? I would take an extra look at list allocations and then decide if its worth to unify one in the terms of another?
