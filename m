From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 16:25:13 +0000
Message-ID: <390235.c2748712042@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#issuecomment-2748712042
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need to remove that merge commit.
`git push origin HEAD~1:ytermusic-update --force-with-lease` should do it. (where origin is the name of the remote that points at your repository)
