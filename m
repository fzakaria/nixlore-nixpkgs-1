From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Mon, 10 Feb 2025 18:31:58 +0000
Message-ID: <357879.c2648902690@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#issuecomment-2648902690
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Redis socket support is now ready. However, Memcached works with either a network connection or a socket, it doesn't accept connections on both: https://docs.memcached.org/serverguide/configuring/#unix-sockets

Do you think it would still be useful to add a socket-only mode to `memcachedTestHook`?
