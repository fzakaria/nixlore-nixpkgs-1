From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: add luaPackages.psl
Date: Fri, 19 Apr 2024 08:41:20 +0000
Message-ID: <305154.c2066108913@nixpkgs.nixlore.dev>
In-Reply-To: <305154@nixpkgs.nixlore.dev>
References: <305154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305154#issuecomment-2066108913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it looks good to me.  Though the http module won't work until fixes in PR #303527 (guarded by eval error now).
