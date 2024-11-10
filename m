From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Sun, 10 Nov 2024 00:58:52 +0000
Message-ID: <348427.c2466530677@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2466530677
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are there any automated editorconfig checks that could possibly fail because of the added coverage of .bash files?

... There are editorconfig checks.  They are usually only run on files changed in the PR.  There are quite a few existing errors in master when it's run on the whole repo, but I verified that there are no errors in .bash files on this PR.
