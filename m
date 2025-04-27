From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] all-packages: pin GHC 9.6 for i686
Date: Sun, 27 Apr 2025 22:53:46 +0000
Message-ID: <402380.r2797761046@nixpkgs.nixlore.dev>
In-Reply-To: <402380@nixpkgs.nixlore.dev>
References: <402380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402380#pullrequestreview-2797761046
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, was about to propose the same. Looks like the least risky way to work around this for now! Breakage from this change looks to be minimal, ShellCheck and pandoc compile (with 9.6 on x86_64-linux, that is).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
