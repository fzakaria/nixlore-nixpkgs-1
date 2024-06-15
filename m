From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Sat, 15 Jun 2024 21:24:06 +0000
Message-ID: <320106.r2120981711@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#pullrequestreview-2120981711
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Needs to have a properly formatted title such as `llvmPackages_12.compiler-rt: fix symlink conflict on darwin`
2. The patch should be added conditionally using `optional`
3. Could you share more details of the issue? I see it's only for LLVM 12. Does this affect later versions?
