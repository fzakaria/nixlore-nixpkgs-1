From: "TheDenast" <TheDenast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 3.5.0 -> 3.7.0
Date: Mon, 10 Feb 2025 17:01:46 +0000
Message-ID: <376477.c2648683872@nixpkgs.nixlore.dev>
In-Reply-To: <376477@nixpkgs.nixlore.dev>
References: <376477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376477#issuecomment-2648683872
X-GitHub-Login: TheDenast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Hi, apparently I was using a legacy formatter which caused the formatting check to fail even after switching the commits around, and `gemset.nix` was already formatted correctly before my changes.

This time I've just applied the package update while keeping formatting correct. However now I seem to fail a codeowner check. Is it anything to do with me or something failed on the backend? (I see an HTTP 502 error there)
