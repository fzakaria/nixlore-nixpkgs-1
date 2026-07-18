From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Sat, 18 Jul 2026 13:23:19 +0000
Message-ID: <416994.r4728575539@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#pullrequestreview-4728575539
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@Emantor, thanks for sticking with this, and sorry the PR sat untouched for so long.

On reflection, I'm happy to leave the commits as-is, since I can see how they can be seen as "logical units", and splitting cleanups into their own commits has various recent examples across nixpkgs:

- https://github.com/NixOS/nixpkgs/pull/528109
- https://github.com/NixOS/nixpkgs/pull/514285
- https://github.com/NixOS/nixpkgs/pull/541659

Your commits fit that pattern, and each commit building (per your `rebase --exec` check, TIL) addresses my bisect concern. So I'll withdraw the squash request.

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
