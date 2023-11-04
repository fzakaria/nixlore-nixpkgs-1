From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sat, 04 Nov 2023 22:12:58 +0000
Message-ID: <265490.c1793567154@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793567154
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though it makes me wonder why this extra conditional is seemingly only needed for Linux.
