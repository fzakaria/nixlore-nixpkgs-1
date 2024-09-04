From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 16:23:29 +0000
Message-ID: <339356.c2329500865@nixpkgs.nixlore.dev>
In-Reply-To: <339356@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#issuecomment-2329500865
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These symbols are in the Nix prelude, are available without any import, and also happen to be available from `lib`:

Thanks for pointing it out, I've removed those changes.
