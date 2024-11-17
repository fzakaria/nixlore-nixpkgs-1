From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: fix quoting of m4_fatal
Date: Sun, 17 Nov 2024 01:36:03 +0000
Message-ID: <355948.c2480883491@nixpkgs.nixlore.dev>
In-Reply-To: <355948@nixpkgs.nixlore.dev>
References: <355948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355948#issuecomment-2480883491
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In gentoo they apparently just hacked `cava` to work-around this: https://bugs.gentoo.org/941845

Given how infrequently `autoconf-archive` is updated, and the possibility of this breaking other packages, I think it still might be a good idea to fix it here.
