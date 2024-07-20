From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: 8.0.37 -> 8.0.38
Date: Sat, 20 Jul 2024 08:55:39 +0000
Message-ID: <327365.c2241050447@nixpkgs.nixlore.dev>
In-Reply-To: <327365@nixpkgs.nixlore.dev>
References: <327365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327365#issuecomment-2241050447
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like 8.0.38 and 8.4.1 cause issues when you try to start a server with a large number of tables.

We might want to consider reverting https://github.com/mysql/mysql-server/commit/28eb1ff112777406cd6587231341b9b47167f9f1 which seems to be the culprit until upstream provide a proper fix.

https://perconadev.atlassian.net/browse/PS-9306
