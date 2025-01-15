From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19: 19.1.6 -> 19.1.7
Date: Wed, 15 Jan 2025 20:12:51 +0000
Message-ID: <373937.r2553816730@nixpkgs.nixlore.dev>
In-Reply-To: <373937@nixpkgs.nixlore.dev>
References: <373937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373937#pullrequestreview-2553816730
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nom-build -A llvmPackages_19 -A tests.cc-wrapper.llvmTests.llvmPackages_19 -A libarchive`

was successful on aarch64-darwin. it built some rust things too due to clang / lldb manages.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
