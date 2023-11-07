From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: copy leap-seconds.list to $out/share/zoneinfo
Date: Tue, 07 Nov 2023 13:58:59 +0000
Message-ID: <265124.c1798574634@nixpkgs.nixlore.dev>
In-Reply-To: <265124@nixpkgs.nixlore.dev>
References: <265124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265124#issuecomment-1798574634
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked this PR, so that only the `leap-seconds.list` file copy is added. The `Hare` related changes can be done on separate PRs.
