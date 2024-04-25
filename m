From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Thu, 25 Apr 2024 07:00:26 +0000
Message-ID: <271307.c2076504186@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2076504186
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the potential speedup from an optimal`withinDirectories` is very use case dependent. In my particular case, the folders I am selecting tend to be leaf-folders with only a few files, so there wouldn't be much savings from skipping the final recurse.

That said, there is a fair bit about `lib.fileset` that I don't fully grok. I only first learned about it a few days ago :)
