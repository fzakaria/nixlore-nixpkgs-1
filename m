From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-15 - last for 24.05
Date: Tue, 21 May 2024 05:52:12 +0000
Message-ID: <312133.c2121800304@nixpkgs.nixlore.dev>
In-Reply-To: <312133@nixpkgs.nixlore.dev>
References: <312133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312133#issuecomment-2121800304
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux regressions seem merge-able to me.  Just one thing really caught my eye (not a merge blocker):
- [x] `wine*staging` gets blocked by a failure in some perl package
  https://hydra.nixos.org/build/260294662
  https://github.com/NixOS/nixpkgs/pull/313326
  
Darwin is still missing quite a lot of binaries, but I hope it will all be fine to merge later today.
