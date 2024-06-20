From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: fix cross compilation
Date: Thu, 20 Jun 2024 22:35:09 +0000
Message-ID: <321288.c2181660552@nixpkgs.nixlore.dev>
In-Reply-To: <321288@nixpkgs.nixlore.dev>
References: <321288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321288#issuecomment-2181660552
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the first two commits (fixing cross compilation, then setting strictDeps = true) should be squashed into a single commit. otherwise, builds fine and looks good to me.
