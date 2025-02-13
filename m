From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release 24.11] gradle 8.10.2 -> 8.12
Date: Thu, 13 Feb 2025 11:31:57 +0000
Message-ID: <381494.c2656317676@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494#issuecomment-2656317676
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that a problem?

Depends on whether build failures of downstream packages are within scope of nixpkgs backwards compatibility. If yes, then that is very much a problem (certain packages even break in-tree because of these updates).
