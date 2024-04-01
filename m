From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: Fix performance regressions introduced in #294347
Date: Mon, 01 Apr 2024 13:41:57 +0000
Message-ID: <300177.c2029778892@nixpkgs.nixlore.dev>
In-Reply-To: <300177@nixpkgs.nixlore.dev>
References: <300177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300177#issuecomment-2029778892
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about making it default to an empty list instead?  i think that more appropriately expresses the semantic of "no value", and should be easier to process.
