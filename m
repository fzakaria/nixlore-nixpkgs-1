From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Sun, 16 Jun 2024 16:06:37 +0000
Message-ID: <318036.c2171754270@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2171754270
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. I'm against reverting this PR, but we can probably introduce a new derivation `jetbrains.jdk_17` and pin the source-built IntelliJ on it.
