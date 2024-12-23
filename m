From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: remove copies of recurseIntoAttrs, add recurseIntoAttrsIf
Date: Mon, 23 Dec 2024 00:32:20 +0000
Message-ID: <367489.c2558685535@nixpkgs.nixlore.dev>
In-Reply-To: <367489@nixpkgs.nixlore.dev>
References: <367489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367489#issuecomment-2558685535
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW the review bot is running now a test that will result in less messages sent.

Basically a map reduce that waits the workers to be done then send all their `report.md`s in one message.

Currently is just a `cat reports/**/*.md > report.md` but let's see how it goes.
