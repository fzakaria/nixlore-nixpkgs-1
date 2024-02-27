From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: don't set -march for overridden target
Date: Tue, 27 Feb 2024 19:18:06 +0000
Message-ID: <291901.c1967432466@nixpkgs.nixlore.dev>
In-Reply-To: <291901@nixpkgs.nixlore.dev>
References: <291901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291901#issuecomment-1967432466
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this change should not be limited to clang only (if possible)

This change wouldn't make any sense for GCC, because GCC is a single-target compiler.  There's no overriding of targets like there is in GCC.  That issue is something else.
