From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Fri, 06 Dec 2024 02:41:45 +0000
Message-ID: <324426.c2521970874@nixpkgs.nixlore.dev>
In-Reply-To: <324426@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#issuecomment-2521970874
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it still make sense to backport this at this stage in the release-cycle?

I think not. It's not a security fix, and we don't seem to fix things on previous stable branches unless it's security-related.
