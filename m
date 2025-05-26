From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-24.11] qrencode: fix build failure
Date: Mon, 26 May 2025 13:23:16 +0000
Message-ID: <410581.c2909742989@nixpkgs.nixlore.dev>
In-Reply-To: <410581@nixpkgs.nixlore.dev>
References: <410581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410581#issuecomment-2909742989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use `git cherry-pick -x`, we just have to resolve the merge conflicts. As @Prince213 points out, that's what the conventions require. I've done that and force-pushed to the PR branch. There is no change to the diff.
