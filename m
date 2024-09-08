From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Sun, 08 Sep 2024 18:57:34 +0000
Message-ID: <332580.c2336788788@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2336788788
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it actually does a much better job of including the queries and parsers correctly compared to what was being done before. This is a much more proper way of doing what the [PR this thread is about](https://github.com/NixOS/nixpkgs/pull/321550) was trying to do. MUCH better than the sketchy bash script.

However I pulled master, made these changes and tested it on the minimal reproduction case, and it still has the same issue, just as bad as before. On enter, and then on every edit to the file, it throws the same error.
