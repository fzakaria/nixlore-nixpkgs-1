From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:08:35 +0000
Message-ID: <272380.c1858031751@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858031751
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it's better to make attempting to recreate this file part of review guidelines

It won't be enough, people aren't going to read/remember ecosystem-specific guidelines, especially for simple version bumps

> maybe even add this as a comment to the start of each deps.json file.

This won't be enough either. Github hides long files in the review screen, and people aren't going to expand a lockfile. A comment _right next_ to the version _could_ work, but I can see how that could fail too.

To be sure, we'd have to find a way to check the lockfile (or notify reviewers) automatically.
