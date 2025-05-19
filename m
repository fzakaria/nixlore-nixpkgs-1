From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] thunderbird-esr(-bin): 128.10.0 -> 128.10.1, thunderbird-latest: 138.0 -> 138.0.1
Date: Mon, 19 May 2025 13:34:42 +0000
Message-ID: <408640.c2891060989@nixpkgs.nixlore.dev>
In-Reply-To: <408640@nixpkgs.nixlore.dev>
References: <408640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408640#issuecomment-2891060989
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `thunderbird-latest` or `thunderbird-esr`, `ld.lld` eats up the memory (32 GiB RAM + 32 GiB swap) and killed.
