From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 02:32:55 +0000
Message-ID: <291209.c2019275653@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2019275653
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix question if you happen to know this: if I wanted to build this file as if it were transplanted into e.g. nixpkgs-unstable, what would be the way? The only thing I can think of is to create a copy of <nixpkgs>, patch in this one file, IFD that, then build .emacs from it... not very scalable if there are many changed files, among other things.

Is there some sort of .overrideFrom , which lets a pkgs.callPackage "reimport" a previous call with its own context?
