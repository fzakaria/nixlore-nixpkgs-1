From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make fetchpatch urls reproducible
Date: Tue, 11 Jun 2024 16:40:14 +0000
Message-ID: <318783.c2161192173@nixpkgs.nixlore.dev>
In-Reply-To: <318783@nixpkgs.nixlore.dev>
References: <318783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318783#issuecomment-2161192173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should add a `name` argument that matches what `fetchpatch` would use before so that this PR causes no rebuilds (which prevents useless redownloads for users and saves build time).
