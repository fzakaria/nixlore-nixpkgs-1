From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rq: remove unneeded PATH export
Date: Fri, 25 Apr 2025 10:03:21 +0000
Message-ID: <401660.r2793629803@nixpkgs.nixlore.dev>
In-Reply-To: <401660@nixpkgs.nixlore.dev>
References: <401660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401660#pullrequestreview-2793629803
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. If such thing is needed in the future, the hook `addBinToPathHook` can now be used.

Reviewed-by: drupol <drupol@users.noreply.github.com>
