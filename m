From: "g00g1" <g00g1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Thu, 12 Jun 2025 20:22:56 +0000
Message-ID: <384302.c2968061275@nixpkgs.nixlore.dev>
In-Reply-To: <384302@nixpkgs.nixlore.dev>
References: <384302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384302#issuecomment-2968061275
X-GitHub-Login: g00g1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had such crash with modsecurity, this pull request fixed the problem
