From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Fri, 13 Dec 2024 09:24:56 +0000
Message-ID: <361506.c2540969201@nixpkgs.nixlore.dev>
In-Reply-To: <361506@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#issuecomment-2540969201
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the current commit style, but again if there's a stronger opinion on how it should be changed let me know.

10 days have passed and @evanjs hasn't responded whether the replacement of the CLI project to a GUI one is acceptable (as decided by upstream where an issue was raised about this). If anyone reports the same in nixpkgs we can add the CLI project that is pinned to an older, non-maintained version. For now I think this PR is ready to merge.

cc @GGG-KILLER @corngood
