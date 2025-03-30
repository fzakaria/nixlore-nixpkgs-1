From: "haennes" <haennes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: init bindfs
Date: Sun, 30 Mar 2025 18:00:04 +0000
Message-ID: <337697.r2727972860@nixpkgs.nixlore.dev>
In-Reply-To: <337697@nixpkgs.nixlore.dev>
References: <337697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337697#pullrequestreview-2727972860
X-GitHub-Login: haennes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

When testing locally nix-diff yields the exact diff that is expected. 
(Tested this by cherrypicking on top of 1e5b653dff12029333a6546c11e108ede13052eb)
Adding this package (as suggested here) should really be done automatically.
Already proven solution for other filesystems

Reviewed-by: haennes <haennes@users.noreply.github.com>
