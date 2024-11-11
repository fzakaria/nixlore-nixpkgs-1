From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: disable tests
Date: Mon, 11 Nov 2024 17:35:13 +0000
Message-ID: <355069.c2468703728@nixpkgs.nixlore.dev>
In-Reply-To: <355069@nixpkgs.nixlore.dev>
References: <355069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355069#issuecomment-2468703728
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify that the package now builds on Lix and the comment is more or less accurate, but I think "opaque" would be slightly more accurate than "immune". Also there are allegedly environments (various Google stuff, containerd) that disable io_uring due to concerns about kernel attack surface.
