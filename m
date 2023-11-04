From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: remove unused pcre
Date: Sat, 04 Nov 2023 15:24:32 +0000
Message-ID: <265463.c1793474191@nixpkgs.nixlore.dev>
In-Reply-To: <265463@nixpkgs.nixlore.dev>
References: <265463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265463#issuecomment-1793474191
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I also forgot to remove [one last reference to `texlive`](https://github.com/NixOS/nixpkgs/pull/264817/files#diff-2f3a26f8ea61a4185fea8652999b5f68bc128a7726943d771b352c4d33d18e6eR23). ^^;
I guess that could be rectified either here or in the course of the next version bump at the latest?
