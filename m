From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Thu, 18 Sep 2025 05:25:44 +0000
Message-ID: <409265.c3305476888@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3305476888
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like we should adjust the definition of `haveLibc`.
