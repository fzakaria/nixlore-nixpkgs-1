From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Mon, 03 Mar 2025 21:13:53 +0000
Message-ID: <383163.c2695547818@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2695547818
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly note to maintainers with commit bit - this pull request is currently blocking my work on porting [Mumble to Darwin](https://github.com/NixOS/nixpkgs/pull/384691). As far as I can see this pull request is fully reviewed and accepted.

Am I missing something?

Of course ne upstream package (`collabora-online`) is broken, but that was broken before this pull request, so nothing I can do about that here.
