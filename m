From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Fri, 13 Dec 2024 16:02:03 +0000
Message-ID: <361506.c2541764859@nixpkgs.nixlore.dev>
In-Reply-To: <361506@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#issuecomment-2541764859
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking we _shouldn't_ backport this to 24.11, even though the package is marked insecure there.
> 
> If we could get the old one building with a new SDK, maybe we could backport that part, but I'm guessing that wouldn't be easy.

I separated the .NET version bump and package version bump into 2 commits, both seems to work.
A manual backport of this PR excluding the last commit should be good.
