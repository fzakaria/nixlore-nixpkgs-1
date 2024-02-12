From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pointing nix-build to a symlink to nixpkgs to build an isoImage fails
Date: Mon, 12 Feb 2024 12:14:52 +0000
Message-ID: <288170.c1938566910@nixpkgs.nixlore.dev>
In-Reply-To: <288170@nixpkgs.nixlore.dev>
References: <288170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288170#issuecomment-1938566910
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#236469 sounds a bit related
though the issue here isn't that it can't resolve links,
but that it treats it as different before and after resolving it?
