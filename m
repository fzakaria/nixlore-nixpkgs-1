From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Wed, 09 Apr 2025 21:48:53 +0000
Message-ID: <385341.r2754881951@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#pullrequestreview-2754881951
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we are approaching the 25.05 release, I think a little breakage of a few out-of tree things doesn't outweigh the benefits that this PR will have moving forward.

The PR looks mostly good to me.

Maybe a release note should mention this change, given that it's technically a breaking change.

Something like this:
```md
The `electron` packages will now provide their headers (available via `electron.headers`) in extracted form instead of in a tarball.
```
