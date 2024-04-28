From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Sun, 28 Apr 2024 06:03:06 +0000
Message-ID: <307268.c2081346783@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2081346783
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflict, please rebase.

Also, should we move `zig = zig_0_11;` to aliases, so that every `zig` in Nixpkgs is guaranteed to be overridden?
