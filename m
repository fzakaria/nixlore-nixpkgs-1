From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: don't drop database on start
Date: Sun, 04 May 2025 18:57:11 +0000
Message-ID: <319858.c2849366906@nixpkgs.nixlore.dev>
In-Reply-To: <319858@nixpkgs.nixlore.dev>
References: <319858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319858#issuecomment-2849366906
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just talked with other people about onlyoffice and data recovery. Normally you can just recover documents from the file cache, therefore the database is always deleted and onlyoffice does not need to do database migrations. The issue I had was that x2t not worked correctly, so the documents could not be written to the file cache.
