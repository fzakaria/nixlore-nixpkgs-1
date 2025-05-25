From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verapdf: 1.26.4 -> 1.26.5
Date: Sun, 25 May 2025 21:36:16 +0000
Message-ID: <390112.c2908098460@nixpkgs.nixlore.dev>
In-Reply-To: <390112@nixpkgs.nixlore.dev>
References: <390112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390112#issuecomment-2908098460
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried building `verapdf` using the commit from this pull request and ended up with yet another hash for the Maven dependencies (`sha256-uFY92BFsIu9B6clwQV3l718DsBxvswANrKEBIFGNXN4=`). Rebuilding it multiple times consistently produced the same hash. It seems that downloading the Maven dependencies is not reproducible and changes over time, which then causes the hash mismatch.
