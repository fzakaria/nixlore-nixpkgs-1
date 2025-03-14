From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage fails on Darwin
Date: Fri, 14 Mar 2025 18:41:17 +0000
Message-ID: <389886.c2725487015@nixpkgs.nixlore.dev>
In-Reply-To: <389886@nixpkgs.nixlore.dev>
References: <389886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389886#issuecomment-2725487015
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perf_data_converter` might be fine to limit to Linux as it processes a linux-kernel specific output. But all the other packages should probably be made compile on Darwin.

I am currently trying the LIBTOOL mod in the bant PR #389713 that I happen to have open anyway.
