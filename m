From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Sun, 26 Nov 2023 19:10:35 +0000
Message-ID: <269552.r1749400639@nixpkgs.nixlore.dev>
In-Reply-To: <269552@nixpkgs.nixlore.dev>
References: <269552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269552#pullrequestreview-1749400639
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also remove an `Env` allocation in one flow, and remove two function applications.
