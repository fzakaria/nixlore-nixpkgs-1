From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Sun, 05 Oct 2025 16:20:53 +0000
Message-ID: <421750.c3369162291@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3369162291
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@rafaelcga](https://github.com/rafaelcga) Have you tried using `zed-editor-fhs` instead?

I was using `zed-editor-fhs` inside systemPackages. I see the same error with the non-FHS one though.

> [@calebegg](https://github.com/calebegg) [@rafaelcga](https://github.com/rafaelcga) Maybe you have already installed the JSON LSP system-wide, then it works properly.

Not that I know of. It was on a fresh install, with only `git`, `wget` and the editor installed as system-wide packages. I wasn't even using Flakes at that point. Unless it was bundled with the `zed-editor-fhs` nixpkg, I doubt it was installed system-wide.
