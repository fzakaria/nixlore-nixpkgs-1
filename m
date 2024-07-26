From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 06:28:04 +0000
Message-ID: <273536.c2252063788@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2252063788
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought on having two packages: the GPU binaries fall back to CPU operation anyway. The only advantage I see for a CPU-only binary is saving space.
