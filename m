From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: Add functionArgs
Date: Mon, 27 Nov 2023 18:15:24 +0000
Message-ID: <266105.c1828373004@nixpkgs.nixlore.dev>
In-Reply-To: <266105@nixpkgs.nixlore.dev>
References: <266105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266105#issuecomment-1828373004
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was a solution to a problem with two solutions - one being this PR and the other one being:
- https://github.com/LnL7/nix-darwin/pull/785

The original problem was in a private repo, but if I recall correctly, `anything` was interfering with the application of module arguments, which, as you know, behaves a bit like
 - #194514
 
as it relies on reflection.
