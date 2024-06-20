From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: don't drop database on start
Date: Thu, 20 Jun 2024 12:37:40 +0000
Message-ID: <319858.c2180566587@nixpkgs.nixlore.dev>
In-Reply-To: <319858@nixpkgs.nixlore.dev>
References: <319858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319858#issuecomment-2180566587
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell. It should be absolutely safe to keep the database. I've restored the database already multiple times because of data loss and it worked without issues all the time.

The only problem I could think of is the absence of database migrations because upstream is dropping everything on startup.
