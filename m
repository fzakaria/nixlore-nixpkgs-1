From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix for binutils 2.44
Date: Wed, 23 Apr 2025 09:46:40 +0000
Message-ID: <401082.c2823724869@nixpkgs.nixlore.dev>
In-Reply-To: <401082@nixpkgs.nixlore.dev>
References: <401082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401082#issuecomment-2823724869
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@quyse I was just preparing the same PR - did you test staging as well? The unstable / yabridge sources inherit their patches attribute from stable, so I would expect them to break with this particular implementation, but I'm still building so I cannot say for sure.
