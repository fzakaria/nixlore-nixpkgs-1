From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Sat, 05 Oct 2024 12:39:43 +0000
Message-ID: <336413.c2395044279@nixpkgs.nixlore.dev>
In-Reply-To: <336413@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#issuecomment-2395044279
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the package could break with every linter update

If I (as package maintainer) accept that risk, can we proceed? This is fundamentally a version bump pr, using pylint in the derivation is not optional unless you want to patch upstream to remove its use.

I understand that you don't think this is a good idea, but if you really care can we have a proper discussion about potential solutions and their tradeoffs on [the repo itself](https://github.com/timbertson/gup), rather than holding up this PR?
