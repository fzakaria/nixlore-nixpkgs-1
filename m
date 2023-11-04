From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sat, 04 Nov 2023 19:32:15 +0000
Message-ID: <265490.c1793536306@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793536306
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because these files already exist, so `ln` fails.
