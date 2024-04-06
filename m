From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zincsearch: fix build
Date: Sat, 06 Apr 2024 03:09:56 +0000
Message-ID: <301997.r1984430755@nixpkgs.nixlore.dev>
In-Reply-To: <301997@nixpkgs.nixlore.dev>
References: <301997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301997#pullrequestreview-1984430755
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to build and run alright for me on Linux x86-64, whereas it is broken at master due to depending on internal symbols removed in Go 1.22. So, LGTM.

Reviewed-by: jchv <jchv@users.noreply.github.com>
