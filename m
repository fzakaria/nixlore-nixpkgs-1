From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-packages: move to new cargo fetcher
Date: Sun, 17 Nov 2024 07:52:30 +0000
Message-ID: <356539.c2481007703@nixpkgs.nixlore.dev>
In-Reply-To: <356539@nixpkgs.nixlore.dev>
References: <356539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356539#issuecomment-2481007703
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Originally git repos were fetched sequentially outside of the multiprocessing part.

Perhaps it should respect `enableParallelBuilding`?

EDIT: enableParallelBuilding may not mean parallelFetching, I suppose
