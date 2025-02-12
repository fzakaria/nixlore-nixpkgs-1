From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.}pwndbg: remove
Date: Wed, 12 Feb 2025 18:36:18 +0000
Message-ID: <380600.c2654547121@nixpkgs.nixlore.dev>
In-Reply-To: <380600@nixpkgs.nixlore.dev>
References: <380600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380600#issuecomment-2654547121
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msanft Thanks, Unfortunately, pwndbg does not have good unit-tests, which makes maintaining support in nixpkgs difficult. For now, it's better to remove it and use our downstream flake instead. This way, users will have a stable and well-tested experience.
Right now I added cross compilation in pwndbg flake ;)
