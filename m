From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdvdnav_4_2_1: fix cross-compilation
Date: Sat, 25 May 2024 06:20:46 +0000
Message-ID: <314507.c2130884000@nixpkgs.nixlore.dev>
In-Reply-To: <314507@nixpkgs.nixlore.dev>
References: <314507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314507#issuecomment-2130884000
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsStatic.libdvdnav_4_2_1
@ofborg build pkgsCross.gnu64.libdvdnav_4_2_1
@ofborg build pkgsCross.aarch64-multiplatform.libdvdnav_4_2_1
