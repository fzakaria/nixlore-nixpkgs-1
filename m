From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Tue, 19 Nov 2024 16:48:32 +0000
Message-ID: <333546.c2486237025@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2486237025
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emilazy, thanks a lot for the quick review! I was actually just about to ping the darwin-maintainers team for a review, but even with the changes you proposed, I'm still running into the same issue, which is: `error: cannot find type 'CGFloat' in scope` *(and many other similar ones)* and `The following build commands failed: CompileSwiftSources normal arm64 com.apple.xcode.tools.swift.compiler`
