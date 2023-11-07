From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Tue, 07 Nov 2023 09:00:54 +0000
Message-ID: <265490.c1798076357@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1798076357
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I inspected the complier-rt source code, and discovered that these files are indeed only built on Linux, so I've updated the check to only do this on Linux.

The Linux-specific code should still be cleaned up, but we're getting close to branch-off and my priority right now is getting the FreeBSD stdenv working again.
