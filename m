From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leo-editor does not run
Date: Thu, 22 Aug 2024 01:51:07 +0000
Message-ID: <334923.c2303518006@nixpkgs.nixlore.dev>
In-Reply-To: <334923@nixpkgs.nixlore.dev>
References: <334923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334923#issuecomment-2303518006
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeronobody0 this has been fixed on the master branch however has not been backported.

I'll create a PR to backport this, in the meantime if using flakes you can update nixpkgs to follow master or nixpkgs-unstable otherwise you can update your channel to follow unstable.

`nix run github:nixos/nixpkgs#leo-editor` works fine for me.

EDIT: [Backport PR Created](https://github.com/NixOS/nixpkgs/pull/336442)
