From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Sat, 02 Aug 2025 17:49:32 +0000
Message-ID: <424775.c3146640197@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3146640197
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPackages.python3` seems to work better than `python3.pythonOnBuildForHost`. Why? I have no idea. It's also not perfect because it's not affected by the issue leading to https://github.com/NixOS/nixpkgs/pull/430368 even though it should, but that does not seem to actually be relevant in practice (and is a fortunate accident here).
