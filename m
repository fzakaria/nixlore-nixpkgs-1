From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.2 pkg-config for protobuf-c
Date: Sat, 09 Mar 2024 09:42:21 +0000
Message-ID: <289979.c1986809217@nixpkgs.nixlore.dev>
In-Reply-To: <289979@nixpkgs.nixlore.dev>
References: <289979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289979#issuecomment-1986809217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe update to .2 instead of applying patches?  Notably I see in announcement:
>  Fix CVE-2024-1931, Denial of service when trimming EDE text on positive replies.

(I just assume that these patches are included; maybe they aren't.  Anyway, that update sounds good to include.)
