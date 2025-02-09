From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: 8.11.1 -> 8.12.0
Date: Sun, 09 Feb 2025 05:25:59 +0000
Message-ID: <379541.c2646076384@nixpkgs.nixlore.dev>
In-Reply-To: <379541@nixpkgs.nixlore.dev>
References: <379541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379541#issuecomment-2646076384
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be worth mentioning in the commit messages that this fixes tools which use netrc (e.g., Cachix), which have been broken since the 8.11.1 bump due to https://github.com/curl/curl/issues/15767.

(For the same reason, it would be fantastic to backport this to 24.11, which is also on curl 8.11.1)
