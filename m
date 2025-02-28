From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 28 Feb 2025 20:16:16 +0000
Message-ID: <367695.c2691474021@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2691474021
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @prusnak for review of `magma-hip: remove ROCm version detection patch, set ROCM_CORE`

I confirm that I was able to successfully build `magma-hip` with ROCm from this PR.

@LunNova maybe let's mark this ready for review and I'll merge? we can still do further fixes in follow-up fixups, I am just afraid we will run into merge conflicts again if we do not merge this PR soon enough.
