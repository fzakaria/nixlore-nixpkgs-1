From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.2
Date: Mon, 05 Feb 2024 13:49:47 +0000
Message-ID: <285472.c1927054855@nixpkgs.nixlore.dev>
In-Reply-To: <285472@nixpkgs.nixlore.dev>
References: <285472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285472#issuecomment-1927054855
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it is not a duplicate as it does not upgrade to 3.28.1 but 3.28.2 instead.

Duplicate work, nonetheless.
I would suggest a "hard merge":

1. Bump 3.27.8 -> 3.28.1 first, giving credits to @gracicot for the hash update;
2. Bump 3.28.1 -> 3.28.2
