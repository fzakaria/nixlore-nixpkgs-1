From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 09:15:43 +0000
Message-ID: <390602.c2742771491@nixpkgs.nixlore.dev>
In-Reply-To: <390602@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#issuecomment-2742771491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you adjust your commit log message to reflect what has been done within this PR ?

Current:

> Introduce a new patch (`fix-darwin-compile-link.patch`) to address
compilation and linking issues on Darwin (macOS) platforms. The patch
modifies the Makefiles to support dynamic library creation (`.dylib`)
and ensures proper linking flags are used.
