From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Tue, 18 Jun 2024 20:32:59 +0000
Message-ID: <318777.c2176921270@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-2176921270
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this now since I don't see anything actionable here. To quote https://www.postgresql.org/docs/current/sql-altercollation.html

> [...] but it can happen in legitimate circumstances, such as when upgrading the operating system to a new __major version__

This is the case here. This is a manual upgrade step.

There are ideas how to do database upgrades here, but as long as we don't have such a mechanism in place, there's nothing we can do.

Hence, won't fix.
