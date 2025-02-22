From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: init module
Date: Sat, 22 Feb 2025 16:09:14 +0000
Message-ID: <383409.rc1966546023@nixpkgs.nixlore.dev>
In-Reply-To: <383409.rc1966512464@nixpkgs.nixlore.dev>
References: <383409@nixpkgs.nixlore.dev> <383409.rc1966512464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383409#discussion_r1966546023
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cross-seed.nix b/nixos/tests/cross-seed.nix

PR to fix: https://github.com/NixOS/nixpkgs/pull/384279

I looked to see if there is a quick fix but it seems that this is actually a flaw with the sandboxing configuration of the module. So I figured it was worth having good discussion about the fix rather than just adding a hacky fix for the test.
