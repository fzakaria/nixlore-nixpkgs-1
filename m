From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: fix build
Date: Sat, 20 Jan 2024 18:07:09 +0000
Message-ID: <282374.c1902210728@nixpkgs.nixlore.dev>
In-Reply-To: <282374@nixpkgs.nixlore.dev>
References: <282374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282374#issuecomment-1902210728
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly a GCC 13 regression? Something like `env.NIX_CFLAGS_COMPILE = "-include cstdint"` might help?

Thanks. It works.
