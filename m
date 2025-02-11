From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher: use steam's FHS profile
Date: Tue, 11 Feb 2025 06:25:14 +0000
Message-ID: <381047.c2649902163@nixpkgs.nixlore.dev>
In-Reply-To: <381047@nixpkgs.nixlore.dev>
References: <381047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381047#issuecomment-2649902163
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `buildFHSEnv` exposes its args as `passthru.args`. I've pushed a change that re-uses the Steam package's implementation.
