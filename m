From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 04:12:20 +0000
Message-ID: <264084.c1784448808@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784448808
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. The test still doesn't seem to work as a regression test because it still passes on wayland at [c236073](https://github.com/NixOS/nixpkgs/commit/c236073d10820c7147f89c3dd2dd5de161c79136). Then again, I was never able to reproduce this bug on wayland in the first place.

@ryneeverett actually, I can reproduce the issue on my wayland laptop setup, will try to update test later today
