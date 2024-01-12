From: "Baltoli" <Baltoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{15,16,17,git}.libcxx: use LIBCXX_CXX_ABI=libcxxabi link flags on darwin
Date: Fri, 12 Jan 2024 09:26:38 +0000
Message-ID: <278945.c1888734202@nixpkgs.nixlore.dev>
In-Reply-To: <278945@nixpkgs.nixlore.dev>
References: <278945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278945#issuecomment-1888734202
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the low-signal comment, but I'd like to +1 this PR @RaitoBezarius[^1] - it's currently blocking me from updating an important project to LLVM 17 and I'd like to avoid waiting for @a-n-n-a-l-e-e's upstream fix to come in LLVM 18 (thanks for the fix, by the way!).

[^1]: Tagging as the code owner - sorry if you're not the right person!
