From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 18 Jun 2024 11:40:50 +0000
Message-ID: <282184.c2175895168@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-2175895168
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using NixOS is there a platform wide config to always have the cuda libraries enabled? @CMCDragonkai 

This seems like a support question, you're more likely to find help on NixOS Discourse or Matrix. But the answer is `nixpkgs.config.cudaSupport = true` and this will trigger a lot of rebuilds

> I get a hash mismatch error in a library that jaxlib is compiling. @aryanjassal 

Interesting, this might be a reproducibility issue with the way we fetch bazel dependencies, in which case this deserves a separate issue
