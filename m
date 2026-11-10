From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Tue, 10 Nov 2026 08:20:05 +0000
Message-ID: <351516.c6762532276@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-6762532276
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not all wrappers hard fail when they can't obtain the required privileges.

Sure, but within the `buildFhsEnv` context, *no* wrapper can obtain these privileges. This implies that none of them do anything useful, so we might as well remove them from `PATH` and have packages explicitly specify their runtime dependencies?
