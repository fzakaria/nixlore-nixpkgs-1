From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Sat, 23 Aug 2025 13:10:42 +0000
Message-ID: <425384.c3216964909@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3216964909
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Froide had the same issue (https://github.com/NixOS/nixpkgs/issues/428830), which was fixed in https://github.com/NixOS/nixpkgs/commit/ae730b371bcd426f2e2aee4c532d3be76949d855. Can/should we apply this kind of fix for other packages over merging this?
