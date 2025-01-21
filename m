From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Tue, 21 Jan 2025 05:45:06 +0000
Message-ID: <375330.c2603708197@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2603708197
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR + https://github.com/NixOS/nixpkgs/pull/365057 and this patch applied has the effect of fixing the problem:

Is all of this actually able to be merged soon? If not I'd rather revert the original PR breakage so I can turn the update bot back on.
