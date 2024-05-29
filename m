From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-24.05] sftpgo: mark as unfreeRedistributable
Date: Wed, 29 May 2024 16:24:51 +0000
Message-ID: <315671.c2137812653@nixpkgs.nixlore.dev>
In-Reply-To: <315671@nixpkgs.nixlore.dev>
References: <315671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315671#issuecomment-2137812653
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-pick check most likely failed due to having to resolve a conflict, which changed the commit hash. (Is this something new or was this always? I don't have much experience with backports, so I can't really tell.)
