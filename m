From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 08:44:38 +0000
Message-ID: <299241.c2024683242@nixpkgs.nixlore.dev>
In-Reply-To: <299241@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#issuecomment-2024683242
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that. I mean, you're doing a refactor, and I appreciate you're doing it conservatively, but in this case we could as well make an opinionated choice - the original motivation was increasing clarity and readability. And again, I think judicious use of `with` can help with that.
