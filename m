From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Sun, 12 Nov 2023 10:48:06 +0000
Message-ID: <266995.c1807088986@nixpkgs.nixlore.dev>
In-Reply-To: <266995@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#issuecomment-1807088986
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppressed the worst of the warnings for regular and ROCm variants.
Not doing any CUDA-specific warnings because it's not cached anyway.
``--amdgpu-target`` warning spam will be fixed by #259068.
