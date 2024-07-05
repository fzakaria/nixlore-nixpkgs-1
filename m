From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Fri, 05 Jul 2024 09:56:33 +0000
Message-ID: <311857.c2210577138@nixpkgs.nixlore.dev>
In-Reply-To: <311857@nixpkgs.nixlore.dev>
References: <311857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311857#issuecomment-2210577138
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madorian This looks like a different issue? Can you try on unstable?

But in any case there is a clean-up PR that really should be backported, but hasn't been merged yet:
https://github.com/NixOS/nixpkgs/pull/318311
