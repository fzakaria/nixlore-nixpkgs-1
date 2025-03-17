From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Mon, 17 Mar 2025 14:52:35 +0000
Message-ID: <390687.c2729817934@nixpkgs.nixlore.dev>
In-Reply-To: <390687@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#issuecomment-2729817934
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this will cause a rebuild of all packages using pnpm, as `pname` has changed
