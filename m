From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] netrw: Fix including {stdlib,stdio,string}.h
Date: Mon, 27 Jan 2025 19:27:23 +0000
Message-ID: <377384.c2616708624@nixpkgs.nixlore.dev>
In-Reply-To: <377384@nixpkgs.nixlore.dev>
References: <377384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377384#issuecomment-2616708624
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport is not needed for NixOS 24.11 because GCC 13 is the default GNU C compiler.
