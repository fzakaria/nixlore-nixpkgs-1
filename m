From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 14:58:21 +0000
Message-ID: <361464.c2514806385@nixpkgs.nixlore.dev>
In-Reply-To: <361464@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#issuecomment-2514806385
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acesyde this new version of `gitversion` seems to segfault when run without arguments, but I'm not familiar with the tool.  I think I'll just leave it out of this PR.  It's also the only thing with a major version upgrade, so I was hesitant to backport it.
