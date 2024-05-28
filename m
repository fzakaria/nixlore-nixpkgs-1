From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Tue, 28 May 2024 08:53:15 +0000
Message-ID: <315121.c2134683257@nixpkgs.nixlore.dev>
In-Reply-To: <315121@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#issuecomment-2134683257
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I guess we just need to unset all the kernel compression options for RISC-V, to preserve the old behaviour.
