From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Sun, 05 Jan 2025 23:24:47 +0000
Message-ID: <371260.c2571787143@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2571787143
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can "squash" your nixfmt commit into the main one, see https://www.geeksforgeeks.org/git-squash/

Then `git push --force-with-lease` updates the PR with the revised commit
