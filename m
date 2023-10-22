From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Sun, 22 Oct 2023 00:15:47 +0000
Message-ID: <261848.r1691350730@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#pullrequestreview-1691350730
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for not getting to this earlier. I am slowly working through my backlog.

Before we merge I wonder if we can make the interface a bit nicer.
I think "empty list means "all"" is suboptimal.  Disabling all formatters is a very reasonable use case. Can we maybe set the default to null and say null = all? Any other solution is also fine with me, but fixing this later will probably be a breaking change.
