From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 19 Apr 2024 03:40:15 +0000
Message-ID: <271071.c2065691200@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-2065691200
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Any update on this PR? I ran into this recently and started fixing it but then saw this PR which seems like the correct fix.

A big issue with the current code is it breaks tools like `nix-update` because the `version` gets set to null. It'd be nice to get auto PR updates on AppImage packages since they typically are very trivial updates.

Let me know if you want any help rebasing this PR or updating the tree-wide fixes.
