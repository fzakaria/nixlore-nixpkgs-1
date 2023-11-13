From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Mon, 13 Nov 2023 07:20:15 +0000
Message-ID: <263149.c1807587133@nixpkgs.nixlore.dev>
In-Reply-To: <263149@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#issuecomment-1807587133
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably remove libibmad und libibumad, as they are included in rdma-core and not developed independently any more.
