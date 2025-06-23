From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.192 -> 0.193
Date: Mon, 23 Jun 2025 20:54:20 +0000
Message-ID: <402441.c2997913639@nixpkgs.nixlore.dev>
In-Reply-To: <402441@nixpkgs.nixlore.dev>
References: <402441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402441#issuecomment-2997913639
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! I keep forgetting to test it. Given that patch is a bit invasive let's fine out why `stack` only gets included from current directory by `clang`, but not `gcc`. Maybe it will help hacking up something less invasive.
