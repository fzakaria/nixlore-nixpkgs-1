From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 14:22:35 +0000
Message-ID: <263048.rc1371859450@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370919357@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370919357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1371859450
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch

I'm testing https://github.com/openai/triton/compare/main...SomeoneSerge:openai-triton:feat/cuda-optional locally now. Once I verified it's not broken, I'll open the PR upstream. I also dropped the md5 thing
