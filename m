From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.zstd: 0.1.1 -> 2024-04-22
Date: Tue, 11 Feb 2025 23:09:25 +0000
Message-ID: <381037.c2652267054@nixpkgs.nixlore.dev>
In-Reply-To: <381037@nixpkgs.nixlore.dev>
References: <381037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381037#issuecomment-2652267054
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the time to test other PRs. Upstream seems rather dead.

What about removing `services.nginx.recommendedZstdSettings` instead so people won't use this casually?
