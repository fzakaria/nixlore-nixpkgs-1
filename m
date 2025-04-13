From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Discourage use of extend
Date: Sun, 13 Apr 2025 11:31:04 +0000
Message-ID: <376033.c2799915054@nixpkgs.nixlore.dev>
In-Reply-To: <376033@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033#issuecomment-2799915054
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [NixOS/amis@ac17880](https://github.com/NixOS/amis/commit/ac17880db0788da07e295cb51b8f412f3bf188ec) is a good example of why I'd love to get rid of all of this. The amount of hoops I need to jump to build a tool for helping release management in nixpkgs due to the oddness of our flake interface is not nice.

This will then also need changes to `lib/flake-version-info.nix`. I hope its behavior can be made to match the released channel behavior.
