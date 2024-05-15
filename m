From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Wed, 15 May 2024 04:44:03 +0000
Message-ID: <309887.r2056875979@nixpkgs.nixlore.dev>
In-Reply-To: <309887@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#pullrequestreview-2056875979
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I independently discovered this and submitted a duplicate PR (above), so this PR is now a) additionally tested via aggressive FreeBSD dogfooding, and b) blocking for https://github.com/NixOS/nixpkgs/pull/296581

Reviewed-by: rhelmot <rhelmot@users.noreply.github.com>
