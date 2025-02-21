From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 21 Feb 2025 23:57:31 +0000
Message-ID: <380683.c2675843098@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2675843098
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's showing that it's skipping some checks, and it kind of looks like it's interpreting the `noBrokenSymlinks: ` prefix on the PR title (or possibly the commit message) as a package name and failing to find it. Should I have named it differently? On the original issue, I went with `stdenv: ` since that was the closest thing I could find, but I forgot to do that here.
