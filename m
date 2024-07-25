From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unreferenced patch files
Date: Thu, 25 Jul 2024 03:20:44 +0000
Message-ID: <329797.c2249284384@nixpkgs.nixlore.dev>
In-Reply-To: <329797@nixpkgs.nixlore.dev>
References: <329797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329797#issuecomment-2249284384
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @rhelmot @Ericson2314 as this removes a bunch of old freebsd patches, please consider having a second look. I dug a bit in the git log and the ones i looked seems to have been dereferenced intentionally.

EDIT: the ofborg eval pointed me at where you load the patches dynamically, closing this...
