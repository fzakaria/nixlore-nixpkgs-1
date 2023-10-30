From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 04:03:38 +0000
Message-ID: <264084.c1784442819@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784442819
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The test still doesn't seem to work as a regression test because it still passes on wayland at c236073d10820c7147f89c3dd2dd5de161c79136. Then again, I was never able to reproduce this bug on wayland in the first place.
