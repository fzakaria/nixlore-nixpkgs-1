From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.6 -> 6.7
Date: Wed, 31 Jan 2024 09:21:23 +0000
Message-ID: <285038.c1918702459@nixpkgs.nixlore.dev>
In-Reply-To: <285038@nixpkgs.nixlore.dev>
References: <285038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285038#issuecomment-1918702459
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not totally convinced this warrants a backport

I did that in the past because each strace release number is in sync with the latest kernel release and usually contains compat fixes for that kernel.
