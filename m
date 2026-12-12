From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Sat, 12 Dec 2026 08:51:44 +0000
Message-ID: <583646.c7648660922@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646#issuecomment-7648660922
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnumake` is not part of `buildInputs` anymore (well, it has never been, but that is another story). That commit does not exist, because I force-pushed over it. That diff is contained within this PR, even if the commit is not.
