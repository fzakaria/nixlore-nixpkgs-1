From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 23 Sep 2025 22:08:48 +0000
Message-ID: <421125.c3325700698@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3325700698
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't see an issue with generating pURL identifiers from existing metadata—it's analogous to how we handled CPEs in the other PR.

Over time, maintainers and contributors can fill in any gaps as needed. In our case at my company, we'll proactively cover the full set of dependencies for the packages we rely on.
