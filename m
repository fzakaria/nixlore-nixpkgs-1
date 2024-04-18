From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Thu, 18 Apr 2024 18:17:30 +0000
Message-ID: <297475.r2009580221@nixpkgs.nixlore.dev>
In-Reply-To: <297475@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#pullrequestreview-2009580221
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry to keep requesting changes here, but this fails the build on aarch64 because that's not a supported platform.

Can you also turn `meta.platforms` into an argument that defaults to `edk2.meta.platforms` but is overridden for the cloudHypervisor?
