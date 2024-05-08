From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Wed, 08 May 2024 19:58:07 +0000
Message-ID: <306716.c2101325714@nixpkgs.nixlore.dev>
In-Reply-To: <306716@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#issuecomment-2101325714
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo @SomeoneSerge Are you available to take a look at this? I hope to merge it before Nixpkgs 24.05 branch-off, in order not to break `singularity` further on the stable channel.

BTW, I received an e-mail from @FynnFreyer reporting that the issue is affected the GPU access of `apptainer` on Nixpkgs 23.11. I guess the same issue would also occur to `singularity`.
