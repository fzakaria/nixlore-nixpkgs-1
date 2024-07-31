From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Wed, 31 Jul 2024 22:10:49 +0000
Message-ID: <324426.c2261545055@nixpkgs.nixlore.dev>
In-Reply-To: <324426@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#issuecomment-2261545055
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to drop the last commit that adds the deprecation warnings? This one is to guide people to use the new interface, and does not mean to be backported.
