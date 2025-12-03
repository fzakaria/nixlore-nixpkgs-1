From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative.sh: optimize - use multiple cores
Date: Wed, 03 Dec 2025 04:34:04 +0000
Message-ID: <411981.c3605052304@nixpkgs.nixlore.dev>
In-Reply-To: <411981@nixpkgs.nixlore.dev>
References: <411981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411981#issuecomment-3605052304
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since parallelMap and parallelRun were reverted, I also reverted this optimization to the original implementation. Please have a look again @mic92
