From: "pylasnier" <pylasnier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: project-slippi/Ishiiruka (not in nixpkgs)
Date: Wed, 07 Aug 2024 12:08:11 +0000
Message-ID: <332856.c2273317344@nixpkgs.nixlore.dev>
In-Reply-To: <332856@nixpkgs.nixlore.dev>
References: <332856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332856#issuecomment-2273317344
X-GitHub-Login: pylasnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you can find a packaging bug in a specific library, of course open a bug for that specific package but from over here your issue does not look like it's caused by any of our doing as it fails to find a library produced by the package itself.

Thank you for the quick reply. Perhaps I opened an issue in the wrong topic, but this feels like a nixpkgs issue because there's a change in behaviour of the build system; it used to find its library but with unstable it no longer can. That feels like a nix build system bug.
