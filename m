From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove lib.mdDoc
Date: Tue, 16 Apr 2024 16:06:40 +0000
Message-ID: <303841.c2059447484@nixpkgs.nixlore.dev>
In-Reply-To: <303841@nixpkgs.nixlore.dev>
References: <303841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303841#issuecomment-2059447484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe having treewide re-writes and deprecations be separate PRs should be the norm in the future. One has a lot of bulk changes but little implications out-of-tree, and the other does not have many changes but many implications out-of-tree.
