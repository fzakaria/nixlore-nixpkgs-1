From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legit: 1.2.0 -> 1.2.0.post0
Date: Sun, 21 Jan 2024 05:11:04 +0000
Message-ID: <281758.r1834970879@nixpkgs.nixlore.dev>
In-Reply-To: <281758@nixpkgs.nixlore.dev>
References: <281758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281758#pullrequestreview-1834970879
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is an odd release since, aside from the pypi release, there's very little mention of it anywhere, no corresponding git tag, and the exact source (including the version number) doesn't seem to have ever been pushed to the git repo. However the source corresponds very closely to https://github.com/frostming/legit/commit/ea2a6d8277adb3795c52167803912a6e7f074eeb (in the master branch) and it has been accepted by other distros.

Builds and works for me.

Reviewed-by: ryneeverett <ryneeverett@users.noreply.github.com>
