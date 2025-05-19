From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Mon, 19 May 2025 14:56:31 +0000
Message-ID: <408710.c2891344910@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2891344910
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether I prefer it, but the other PR, as long as it depends on `pkgsStatic` is not acceptable at all, I think. We must keep the door open to remove `pkgsStatic` and adding this dependency would only defer this very problem until later when we actually do want to remove `pkgsStatic` from inside nixpkgs.

Edit: But it seems like there is just no good way out of this, so maybe this ordering approach is the best we can do.
