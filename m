From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: avoid overriding makeFlags
Date: Sun, 29 Dec 2024 18:35:31 +0000
Message-ID: <368865.c2564808480@nixpkgs.nixlore.dev>
In-Reply-To: <368865@nixpkgs.nixlore.dev>
References: <368865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368865#issuecomment-2564808480
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that the other one is merged, I think this can be closed.

These two PRs are related but somewhat orthogonal.  That one only fix `glibcInfo`.  This PR fixes `makeFlags` for `glibc`.
