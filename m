From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Jan 2024 15:54:22 +0000
Message-ID: <271071.c1908415463@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-1908415463
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looking at it closer, these packages explicitly pass `pname`+`version` but not `name`; assuming the appimage tooling passes it.

Looks like we do need the treewide fixes in this PR. Please squash them into one `tree-wide:` commit.
