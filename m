From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Mon, 09 Mar 2026 03:25:54 +0000
Message-ID: <400745.c4020852207@nixpkgs.nixlore.dev>
In-Reply-To: <400745@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#issuecomment-4020852207
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ed9w2in6 @emilazy mas now runs on only macOS 13+.

mas is built with Swift 6.2+, which is available via Xcode on macOS 15+ or via separate swift tools, which work on the latest macOS 14, but I'm not sure about macOS 13.

Unless you want to spend time getting old versions of mas running on older versions of macOS, can this PR please be closed to remove it from everyone's backlog of open involved PRs?

PS: I will release mas 6.0.0 soon. It's bot a huge update, but SemVer requires a major version bump because 6.0.0 will remove a flag, replacing its functionality with a combo of flags. Just a heads up that you might want to package a new mas version in a day or so.

Thanks.
