From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with cudaSupport enabled)
Date: Fri, 17 Nov 2023 19:36:58 +0000
Message-ID: <266184.c1816980218@nixpkgs.nixlore.dev>
In-Reply-To: <266184@nixpkgs.nixlore.dev>
References: <266184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266184#issuecomment-1816980218
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah; I think you can only have a single "backend" enabled at a time.  I got `rocm` to build - but gave up when I realized my hardware uses gfx1103 and that won't have support until rocm 6.0 releases...
