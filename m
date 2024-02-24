From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.6.2 -> 6.6.3
Date: Sat, 24 Feb 2024 20:43:54 +0000
Message-ID: <290493.c1962727124@nixpkgs.nixlore.dev>
In-Reply-To: <290493@nixpkgs.nixlore.dev>
References: <290493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290493#issuecomment-1962727124
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure why test-bookmarks-corner-case.t fails on aarch64-linux.
Might be a flaky one; let's try again.

@ofborg build mercurial.passthru.tests
