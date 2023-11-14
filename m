From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.versioneer: Fix hash
Date: Tue, 14 Nov 2023 22:03:53 +0000
Message-ID: <267492.c1811434933@nixpkgs.nixlore.dev>
In-Reply-To: <267492@nixpkgs.nixlore.dev>
References: <267492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267492#issuecomment-1811434933
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it causes more than 1000 rebuilds (general staging branch threshold), but I think since this is python packages they are quicker to build and it can be merged directly to master.
