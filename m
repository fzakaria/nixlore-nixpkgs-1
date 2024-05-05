From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "llvmPackages.lldb: combine `out` and `lib` outputs on Darwin"
Date: Sun, 05 May 2024 19:45:39 +0000
Message-ID: <309332.c2094926533@nixpkgs.nixlore.dev>
In-Reply-To: <309332@nixpkgs.nixlore.dev>
References: <309332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309332#issuecomment-2094926533
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review, and my apologies for the mistake. I had to fix the codelldb extension, so of course dropping the output would be a breaking change. If only there were a way to enforce that people used the library functions to access outputs, so having separate outputs could be an optimization rather than part of a package’s interface.
