From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Sat, 08 Mar 2025 18:14:35 +0000
Message-ID: <386680.c2708426595@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#issuecomment-2708426595
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong about the `NODE_PATH` . When I made the changes I just tested it and saw that it worked, so didn't realise the path was actually incorrect. Thanks for bringing it to my attention!

I've updated my PR with the fix and added @peat-psuwit as a co-author on the commit, since they were the one who caught it.

I'm indifferent to which PR ends up being merged, as long as the package is updated :blush:
