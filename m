From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Sun, 29 Oct 2023 19:17:31 +0000
Message-ID: <264084.c1784201732@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784201732
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We originally pinned this to electron_22 to avoid mismatches with upstream, see #252061. Upstream is on 27.0.2 now, so could you pin this to `electron_27` instead of `electron` please?

greetings !

I am not familiar enough with electron ecosystem. usually in nixpkgs, packages only pinned when necessary. Is there a nixos test we could write to check that app is at least not blank screen ? then we could just use latest electron
