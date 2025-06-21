From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Sat, 21 Jun 2025 18:11:56 +0000
Message-ID: <400941.c2993704929@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-2993704929
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have one ask: can we add bash onto `PATH` for bazel? (see `defaultShellUtils`).

I'd prefer to look into it separately after it gets merged, there could be multiple ways to make those rules work which needs some looking into first (long-term would be nice to convert most of current nixos patches to configuration options or patches on bazel side)

Note: 8.3.0 is coming soon too but not released yet, that'll also be a folllow-up
