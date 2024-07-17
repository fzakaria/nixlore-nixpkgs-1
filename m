From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Wed, 17 Jul 2024 13:15:34 +0000
Message-ID: <326407.c2233299961@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2233299961
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Pandapip1 If we first require all new/changed files to be formatted without doing the treewide format, anybody branching off master would have to format all of the files they're touching to make their PR valid.

~~How about this: CI checks if files that are already nixfmt-rfc-style-compliant have become non-compliant, or if a new non-compliant file has been added?~~

EDIT:

> My proposed solution to this is to change this PR to enforce formatting of changed files only if they were previously formatted already, so that e.g. it wouldn't be enforced for all files that aren't part of the treewide reformat, including all-packages.nix. We can deal with these special files in the future at some point instead (e.g. see https://github.com/NixOS/nixfmt/issues/223)

Great minds think alike, lol. +1 to this solution.
