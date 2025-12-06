From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Sat, 06 Dec 2025 21:24:42 +0000
Message-ID: <351928.c3621171468@nixpkgs.nixlore.dev>
In-Reply-To: <351928@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#issuecomment-3621171468
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it broke `/usr/lib` for proper `i686-linux` targets by starting to link to mostly empty `/usr/lib64`. Proposed a trivial fix as:
- https://github.com/NixOS/nixpkgs/pull/468536
