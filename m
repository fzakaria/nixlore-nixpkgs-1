From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 17:22:43 +0000
Message-ID: <268600.c1819500360@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#issuecomment-1819500360
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, probably that's more generic. I think I can add `--replace "$^O eq 'darwin'" '0'` to disable the checks instead of removing the checks.

That OK with me, although a patch would be safer as it would fail to apply if future versions change this logic (which is desired imho).
