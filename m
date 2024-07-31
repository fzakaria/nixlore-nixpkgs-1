From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Wed, 31 Jul 2024 06:00:19 +0000
Message-ID: <327064.c2259732887@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2259732887
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just throwing an idea here, what if we allowed "import from builtin" that would allow us to store lockfiles in a different repo, fetch them lazily and still use them at eval time. It would still slow down eval, but not nearly as much as arbitrary IFD.
