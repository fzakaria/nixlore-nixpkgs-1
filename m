From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: add luaPackages.psl
Date: Sat, 20 Apr 2024 05:10:28 +0000
Message-ID: <305154.c2067556765@nixpkgs.nixlore.dev>
In-Reply-To: <305154@nixpkgs.nixlore.dev>
References: <305154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305154#issuecomment-2067556765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You broke this again.  `luarocksConfig.variables` needs to be used, not `luarocksConfig`.
