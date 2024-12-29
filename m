From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] zfs-replicate: 3.2.13 -> 4.0.0
Date: Sun, 29 Dec 2024 12:04:37 +0000
Message-ID: <369002.c2564702986@nixpkgs.nixlore.dev>
In-Reply-To: <369002@nixpkgs.nixlore.dev>
References: <369002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369002#issuecomment-2564702986
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi for commiters as context as this is a major version bump.
since lz4 1.10.0 the legacy command lz4c is disabled by default (and we don't enable that either).
 <4.0.0 uses that command.
The only notable change between 3.2.13 and 4.0.0 is the switch from lz4c to lz4, see https://github.com/alunduil/zfs-replicate/compare/v3.2.13...v4.0.0
The package is currently un-usable due to the missing compat command in lz4

Ref https://github.com/NixOS/nixpkgs/issues/368276
