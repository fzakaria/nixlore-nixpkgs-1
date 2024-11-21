From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: always wrap with wrapGAppsHook3
Date: Thu, 21 Nov 2024 20:36:30 +0000
Message-ID: <357973.c2492265235@nixpkgs.nixlore.dev>
In-Reply-To: <357973@nixpkgs.nixlore.dev>
References: <357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357973#issuecomment-2492265235
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to globally do this?

That would negate the whole point of using nix: packages shouldn't require something to be installed globally.

> So many programs require this little hack and it's annoying to have to merge a PR for each one.

Most of the programs are properly wrapped, this one was missed out during the last refactoring.
