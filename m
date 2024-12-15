From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, llvmPackages.clang*: Introduce nixSupport.cc-cflags-link, use it to silence warnings
Date: Sun, 15 Dec 2024 16:12:44 +0000
Message-ID: <356189.c2543933012@nixpkgs.nixlore.dev>
In-Reply-To: <356189@nixpkgs.nixlore.dev>
References: <356189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356189#issuecomment-2543933012
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm going to abandon this one for now, since it received no interest.

I currently understand the compiler driver is meant to have logic in it to consume link flags to avoid errors of this form (but it wasn't working in some cases, and the situation is improving), so maybe having a separate link flags is unnecessary after all.
