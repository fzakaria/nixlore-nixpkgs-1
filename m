From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attrbute for sri hashes
Date: Thu, 13 Mar 2025 10:37:46 +0000
Message-ID: <389461.c2720774788@nixpkgs.nixlore.dev>
In-Reply-To: <389461@nixpkgs.nixlore.dev>
References: <389461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389461#issuecomment-2720774788
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Before you undraft this, the hash of the main commit should be put in `.git-blame-ignore-revs` by another commit in this PR.
