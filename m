From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Mon, 23 Oct 2023 02:01:14 +0000
Message-ID: <262623.r1691593892@nixpkgs.nixlore.dev>
In-Reply-To: <262623@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#pullrequestreview-1691593892
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested again with 60421a1622ac05433afcf0179ff46f937e10096c and now browserpass does work without needing to set  the old `nixpkgs.config.firefox.enableBrowserpass` option any more. Thanks!

I see you updated the test to use `programs.firefox.enable` too now. :+1: 

Do we need to update release notes to let people know they may need to switch to `programs.firefox.enable` instead of installing the `firefox` package?

Reviewed-by: aij <aij@users.noreply.github.com>
