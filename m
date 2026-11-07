From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Sat, 07 Nov 2026 13:10:06 +0000
Message-ID: <320323.c6707364788@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-6707364788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a safe bet and just prevents stupid errors when creating new DBs. I've been rocking it for years with no problems. I more often encounter stupid issues around DynamicUser and postgres' Unix domain sockets.
