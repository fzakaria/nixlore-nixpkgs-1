From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bunch: drop
Date: Sun, 25 May 2025 17:39:20 +0000
Message-ID: <410862.c2907966430@nixpkgs.nixlore.dev>
In-Reply-To: <410862@nixpkgs.nixlore.dev>
References: <410862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410862#issuecomment-2907966430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last release on pypi.org in 2011. Maybe we should use `unstableGitUpdater` for this one.

Then again, this is a leaf package and we might just want to yank it. No official maintainer since its inception, that we could ping.
