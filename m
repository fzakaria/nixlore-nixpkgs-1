From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 21:23:51 +0000
Message-ID: <283592.c1915596783@nixpkgs.nixlore.dev>
In-Reply-To: <283592@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#issuecomment-1915596783
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll update the PR to include `meta.platforms` and use `finalAttrs` pattern with old build instructions - since what we have now borks out on x86_64-darwin.
