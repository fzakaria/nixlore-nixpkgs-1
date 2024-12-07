From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] lix: only use LTO with GCC
Date: Sat, 07 Dec 2024 07:53:55 +0000
Message-ID: <362720.c2524994408@nixpkgs.nixlore.dev>
In-Reply-To: <362720@nixpkgs.nixlore.dev>
References: <362720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362720#issuecomment-2524994408
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build lixVersions.lix_2_90 lixVersions.lix_2_91
@ofborg test nix-misc.lix
