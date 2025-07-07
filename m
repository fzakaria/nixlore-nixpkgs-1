From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est: 0-unstable-2021-06-22 -> 2.8.7
Date: Mon, 07 Jul 2025 08:00:16 +0000
Message-ID: <415439.c3043882386@nixpkgs.nixlore.dev>
In-Reply-To: <415439@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439#issuecomment-3043882386
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not notice that there was a p4est-sc lib in debian by searching repology. The name libsc was borrowed from the github repo  and gentoo package libsc.
I will keep the orginal name p4est-sc in sync with debian. This also avoid renaming petsc-sc to libsc which might cause confusion.
