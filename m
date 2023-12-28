From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Thu, 28 Dec 2023 13:48:54 +0000
Message-ID: <276695.c1871194882@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1871194882
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your contribution @katexochen, I was wondering who should maintain those extension up to date because they're like mini python pkgs.

So far as you've mentioned there are 2 types of extension :
- Those that can be packaged easily (don't need much dependencies)
- Those that need to be packaged manually.

There is probably a way to automate the upgrade for the first one, for now, running the query/update script manually is already a step in the right direction as we previously had no extension support.

I will try and do some testing of some extension and report how it went.
