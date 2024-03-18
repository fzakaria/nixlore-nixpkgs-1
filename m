From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Mon, 18 Mar 2024 18:05:35 +0000
Message-ID: <295557.c2004599934@nixpkgs.nixlore.dev>
In-Reply-To: <295557@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#issuecomment-2004599934
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My question re the frequency of `refresh-tarballs.bash` was based on the mistaken assumption that it's run regularly for Linux and when run would always run for Darwin too but it seems the target platform is explicitly specified?
