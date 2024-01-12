From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth makes system unable to boot after garbage collection
Date: Fri, 12 Jan 2024 14:02:11 +0000
Message-ID: <280505.c1889289437@nixpkgs.nixlore.dev>
In-Reply-To: <280505@nixpkgs.nixlore.dev>
References: <280505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280505#issuecomment-1889289437
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that plymouth is somehow keeping a hidden reference to something (so because it's hidden, it gets gc-ed).

I'll move the issue to NixOS/nixpkgs as it's an issue with a specific package, not the package manager itself.
