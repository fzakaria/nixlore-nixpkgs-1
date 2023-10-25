From: "EdSwordsmith" <EdSwordsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 16:08:52 +0000
Message-ID: <263351.c1779611732@nixpkgs.nixlore.dev>
In-Reply-To: <263351@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#issuecomment-1779611732
X-GitHub-Login: EdSwordsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I like the creative solution, I think we need to follow conventions as close as possible to stay consistent.
> 
> It seems like most packages use an underscore before their name on import and commit, and the normal number in the `pname`.
> 
> https://github.com/NixOS/nixpkgs/blob/c0c78361164a6601c8c0ce0b8560891f42c053f0/pkgs/top-level/all-packages.nix#L1463-L1479
> 
> Examples of commits: [af48412](https://github.com/NixOS/nixpkgs/commit/af484128b9fb0ac7dde3ab10c92ca768df766572), [0ad3568](https://github.com/NixOS/nixpkgs/commit/0ad3568114382c0f50e83a13991370a13a6aab06)

I understand, I've changed it to be _0xproto now.
