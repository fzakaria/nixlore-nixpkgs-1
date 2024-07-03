From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.17.1 -> 0.18.1
Date: Wed, 03 Jul 2024 06:32:38 +0000
Message-ID: <323960.c2205197388@nixpkgs.nixlore.dev>
In-Reply-To: <323960@nixpkgs.nixlore.dev>
References: <323960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323960#issuecomment-2205197388
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the version test should be using the new -version flag from 1.18.0?

There seems to be a bug with the `-version` flag, as it requires a placeholder "value".
Will report the bug upstream.

Since opening v0.18.2 has been released but has the same issue.
I will reopen a new PR either with v0.18.3, where the version bug is fixed, or if that takes too long just v0.18.2 directly.
