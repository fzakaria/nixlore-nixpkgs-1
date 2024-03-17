From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: Remove Darwin bootstrapping hack
Date: Sun, 17 Mar 2024 17:00:18 +0000
Message-ID: <296684.c2002539026@nixpkgs.nixlore.dev>
In-Reply-To: <296684@nixpkgs.nixlore.dev>
References: <296684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296684#issuecomment-2002539026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I removed this as part of my change to update the darwin bootstrap tools as building the older libxml2 crashes clang-16.
- https://github.com/NixOS/nixpkgs/pull/295558
- https://github.com/NixOS/nixpkgs/pull/295557

I can confirm x64 and aarch64 stdenv build with my changes which i am aiming to get in for the next staging cycle.
