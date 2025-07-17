From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 19:05:39 +0000
Message-ID: <425529.c3085139990@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3085139990
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the aarch64 failures are due to libxml2 having changed its soname from .so.2 to .so.16 so I won't fix those. I think this PR is ready.
