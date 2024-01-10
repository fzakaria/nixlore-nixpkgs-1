From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Avoid cross compiling if the build platform can execute host binaries
Date: Wed, 10 Jan 2024 22:00:36 +0000
Message-ID: <280126.c1885807152@nixpkgs.nixlore.dev>
In-Reply-To: <280126@nixpkgs.nixlore.dev>
References: <280126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280126#issuecomment-1885807152
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems reasonable to me. For the history, `CMAKE_CROSSCOMPILING` was introduced in e84bd8db9f6ebacd46e21009e40c0a402930dc5b.
