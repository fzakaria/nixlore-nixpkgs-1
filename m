From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Mon, 29 Apr 2024 09:54:47 +0000
Message-ID: <306048.c2082315657@nixpkgs.nixlore.dev>
In-Reply-To: <306048@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#issuecomment-2082315657
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, not sure if this is correct, but having fixed some stuff with the package locally, it looks like it requires >8GB of `/tmp` space to build? I use tmpfs for my `/tmp` so it broke for me. Otherwise I was tempted to ask you to add me as a maintainer too because I'll be using this package a _lot_ lol
