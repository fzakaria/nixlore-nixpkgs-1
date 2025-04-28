From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: 0.36.6 -> 0.36.6-unstable-2025-07-17, bump electron
Date: Mon, 28 Apr 2025 19:27:33 +0000
Message-ID: <402588.r2800476426@nixpkgs.nixlore.dev>
In-Reply-To: <402588@nixpkgs.nixlore.dev>
References: <402588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402588#pullrequestreview-2800476426
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Since this is a very meta package (electron binary downloader + code-editor + run-the-code-using-the-downloaded-electron), I'd assume it would work with any electron version.

We can’t just assume things! The “meta”ness has nothing to do with it—electron-fiddle is a normal Electron app that happens to also have some “meta” functionality, and all concerns that apply to normal Electron apps apply here as well. Electron adds breaking changes in almost every major release—see https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445127278 and https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2794673572, for example. Even if this happens to work at this moment in time, it’s definitely going to break in the future.
