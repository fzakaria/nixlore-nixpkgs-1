From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_git: 18.0.0-unstable-2023-10-04 -> 18.0.0-unstable-2023-12-13
Date: Tue, 06 Feb 2024 08:28:39 +0000
Message-ID: <286525.c1929006994@nixpkgs.nixlore.dev>
In-Reply-To: <286525@nixpkgs.nixlore.dev>
References: <286525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286525#issuecomment-1929006994
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both tests passed. Looks like I don't have to worry about `pkgsStatic.llvmPackages_git.libcxx`, since it already fails for `llvmPackages_17`? 😅
