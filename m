From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Sun, 09 Jun 2024 06:32:02 +0000
Message-ID: <318440.c2156348767@nixpkgs.nixlore.dev>
In-Reply-To: <318440@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#issuecomment-2156348767
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the `-v` argument is broken:

should be fixed now; it would normally get these from `git`, so ~~needed `leaveDotGit = true`~~ i plumbed the `rev` and `version` fields from the nix expression through to `git_info.hpp`
```
$ sysvol -v
Commit: 56d7dcda4b246e71b2c6d29cbb2315bddf446032
Date: 2024-06-07
```
