From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Tue, 17 Sep 2024 23:51:20 +0000
Message-ID: <342670.r2311358590@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#pullrequestreview-2311358590
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to find some time to look into this in more detail.  It seems like a good idea.

- does the lock file contain all dependencies for all RIDs we might want to build?
- does it contain dependencies that might also be in `dotnet-sdk.packages`?

Cc: @NixOS/dotnet
