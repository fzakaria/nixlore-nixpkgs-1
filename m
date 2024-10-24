From: "Peter-Flynn" <Peter-Flynn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert #16903 zfs: Force sync on shutdown
Date: Thu, 24 Oct 2024 21:38:50 +0000
Message-ID: <343014.c2436382406@nixpkgs.nixlore.dev>
In-Reply-To: <343014@nixpkgs.nixlore.dev>
References: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014#issuecomment-2436382406
X-GitHub-Login: Peter-Flynn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matdibu You're misunderstanding the point of `sync = disabled`. It prevents explicit requests for synchronous transactions, and makes everything asynchronous. The average person disabling `sync` is absolutely not okay with avoidable data loss upon shutdown.
