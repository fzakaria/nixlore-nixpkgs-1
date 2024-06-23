From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: ensure newline in --files-from
Date: Sun, 23 Jun 2024 11:08:40 +0000
Message-ID: <319807.c2184946197@nixpkgs.nixlore.dev>
In-Reply-To: <319807@nixpkgs.nixlore.dev>
References: <319807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319807#issuecomment-2184946197
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please amend the test in nixos/tests/restic.nix so that it checks that the backup produced by `remote-from-file-backup` has correct contents: we actually have a test that exercises `paths` and `dynamicFilesFrom` at the same time, but that one didn't check backup's contents.
> 
> Other than that, this change seems fine.

Thanks! Added a check for it
