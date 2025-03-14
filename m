From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 14 Mar 2025 23:39:02 +0000
Message-ID: <385143.c2726010299@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2726010299
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I just pushed a change to the examples, to only use declarative containers, as well as document the dangers of mix-and-matching packages. Does this look better to you? (Disclaimer: it's not what I use on my production systems, because moving things towards a declarative container takes more work than I'm currently willing to allocate to it. But I see no reason why it wouldn't work)

-------

For everyone, WDYT about the names? Please emoji:
- :+1: for `desync`
- :smile: for `track`
- :rocket: for `gate`
