From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 28 Feb 2025 18:02:23 +0000
Message-ID: <380683.c2691250038@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2691250038
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what's recommended with respect to attribute set consistency across platforms -- I've previously been told that packages should be present across platforms even if they are unsupported because missing attributes issue an `abort` instead of a `throw` (which can be caught).

I can see this reasoning for package sets etc., where you don't really want to evaluate all at once.

I find it really inconvenient to run tests, though. It should be possible to run all tests at once, otherwise nobody will be bothered to run them at all (not that anyone would do so anyway... :D).
