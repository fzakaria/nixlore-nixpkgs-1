From: "KoHcoJlb" <KoHcoJlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Wed, 04 Sep 2024 15:32:13 +0000
Message-ID: <339412.c2329387052@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2329387052
X-GitHub-Login: KoHcoJlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or `xar` could use `e2fsprogs` with fuse disabled
`macfuse` went closed-source awhile back, so It's not possible to build it from source
