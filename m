From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redisTestHook: fix failure when run directory already exists
Date: Wed, 25 Jun 2025 09:28:14 +0000
Message-ID: <419823.c3004076487@nixpkgs.nixlore.dev>
In-Reply-To: <419823@nixpkgs.nixlore.dev>
References: <419823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419823#issuecomment-3004076487
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-p` was originally used for the `mkdir` but (accidentally?) removed in #408185 (cc @mweinelt)
