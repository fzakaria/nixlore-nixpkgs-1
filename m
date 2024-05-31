From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamin: fix build on darwin
Date: Fri, 31 May 2024 11:27:52 +0000
Message-ID: <315846.c2141835422@nixpkgs.nixlore.dev>
In-Reply-To: <315846@nixpkgs.nixlore.dev>
References: <315846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315846#issuecomment-2141835422
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 315846` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- gtetrinet
- perl536Packages.Gnome2
- perl536Packages.Gnome2.devdoc
- perl536Packages.Gnome2VFS
- perl536Packages.Gnome2VFS.devdoc
- perl538Packages.Gnome2
- perl538Packages.Gnome2.devdoc
- perl538Packages.Gnome2VFS
- perl538Packages.Gnome2VFS.devdoc

  1 package failed to build:

- codeblocksFull

  1 package built:

- fam (gamin)
