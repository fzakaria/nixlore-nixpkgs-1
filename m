From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Tue, 21 Jan 2025 13:29:49 +0000
Message-ID: <375160.c2604742740@nixpkgs.nixlore.dev>
In-Reply-To: <375160@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#issuecomment-2604742740
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think this is a win for `replaceVars`'s semantics, even though there was a bit of breakage, because this unsubstituted variable was absolutely a bug.

Yes, fully agree. I am working on a way to better test all the replaceVars, so that we get the benefit of both: Fixing broken code, without breaking anything on master or staging. Right now my plan is still... an idea, though ;)
