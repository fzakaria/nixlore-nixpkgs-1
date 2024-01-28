From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mysql80: 8.0.35 -> 8.0.36
Date: Sun, 28 Jan 2024 16:45:35 +0000
Message-ID: <284384.r1847588935@nixpkgs.nixlore.dev>
In-Reply-To: <284384@nixpkgs.nixlore.dev>
References: <284384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284384#pullrequestreview-1847588935
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything build on x86_64 linux and tests are passing.

The darwin x86_64 ofborg build failure is a timeout that seems to be unrelated to this change.

  10 packages built:

- libmysqlconnectorcpp
- mysql-workbench
- mysql80
- mysql80.static
- python310Packages.mysql-connector
- python310Packages.mysql-connector.dist
- python311Packages.mysql-connector
- python311Packages.mysql-connector.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
