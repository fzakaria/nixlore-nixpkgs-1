From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: pass -fpermissive to C compiler
Date: Thu, 02 Jan 2025 20:04:14 +0000
Message-ID: <370050.c2568306451@nixpkgs.nixlore.dev>
In-Reply-To: <370050@nixpkgs.nixlore.dev>
References: <370050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370050#issuecomment-2568306451
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR to use `env.NIX_CFLAGS_COMPILE = "-fpermissive";` instead. I think it likely that future C compilers will find other parts of the ancient MosML code base objectionable.
