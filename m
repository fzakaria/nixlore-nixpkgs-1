From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: Add dependencies for '.note.dlopen' to rpath
Date: Mon, 15 Jul 2024 00:29:36 +0000
Message-ID: <325126.r2176746623@nixpkgs.nixlore.dev>
In-Reply-To: <325126@nixpkgs.nixlore.dev>
References: <325126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325126#pullrequestreview-2176746623
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's too bad there is no existing place to land a unit test for these changes. 

I've run them successfully (along with the rest of the systemd 256.2 patch stack) on my actual machine, and can say that both in theory (such as I understand it) and in practice this change produces a working system.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
