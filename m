From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build with valgrind if available on host platform
Date: Thu, 29 Aug 2024 07:33:17 +0000
Message-ID: <337065.c2316909469@nixpkgs.nixlore.dev>
In-Reply-To: <337065@nixpkgs.nixlore.dev>
References: <337065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337065#issuecomment-2316909469
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, to get this to build on riscv64-linux I had to disable the `intel` and `iris` drivers. I also rebased my build onto master.
