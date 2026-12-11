From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] is-it-slop: init at 0-unstable-2026-11-21
Date: Fri, 11 Dec 2026 15:17:04 +0000
Message-ID: <600744.c7625017869@nixpkgs.nixlore.dev>
In-Reply-To: <600744@nixpkgs.nixlore.dev>
References: <600744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600744#issuecomment-7625017869
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently this only works for rust projects, i.e. repos with a `Cargo.toml` in the repo root. related issue: https://github.com/sermuns/is-it-slop/issues/12

example on a real project (name hidden):
```
❯ ./result/bin/is-it-slop --check user/repo
checking 'https://github.com/user/repo'
it is 9y 7mo 1d 17h old

looking for outdated dependencies

checking for sussy files in the repo

checking recent commits for sussy co-authors

checking for sussy files in .gitignore

slop score: 2
- sussy co-authors:
  - Cursor <cursoragent@cursor.com>
  - Copilot App <223556219+Copilot@users.noreply.github.com>
```
will add it in `meta.description` now
