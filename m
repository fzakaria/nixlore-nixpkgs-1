From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Mon, 09 Dec 2024 09:03:41 +0000
Message-ID: <307184.c2527325579@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2527325579
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second overwrites what did the first
This comment discusses the rationale; https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582419756

AFAIU it has the effect of reversing the order of objects in the archive, so the second invocation sets the order straight.
