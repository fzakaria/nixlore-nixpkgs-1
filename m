From: "francocalvo" <francocalvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.13 -> 51.15; add Gliczy as maintainer
Date: Thu, 14 Nov 2024 00:14:56 +0000
Message-ID: <353501.c2475083792@nixpkgs.nixlore.dev>
In-Reply-To: <353501@nixpkgs.nixlore.dev>
References: <353501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353501#issuecomment-2475083792
X-GitHub-Login: francocalvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take this as a chance to ask if something changed in Bottles? I used to install games no problem with it, and now I get a write error:

`02b4:err:virtual:allocate_virtual_memory out of memory for allocation, base (nil) size 70d08000
02b4:err:virtual:try_map_free_area mmap() error Cannot allocate memory, range 0x90000000-0xd04000, unix_prot 0.
` 

Looking around, I found people had the same issue on Nix: https://www.reddit.com/r/NixOS/comments/1f3xi3i/wine_has_problems_writing_to_disk/
