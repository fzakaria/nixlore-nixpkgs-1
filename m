From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib/` flake: fix `lib.version`
Date: Mon, 26 Feb 2024 19:53:16 +0000
Message-ID: <288812.r1901875664@nixpkgs.nixlore.dev>
In-Reply-To: <288812@nixpkgs.nixlore.dev>
References: <288812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288812#pullrequestreview-1901875664
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good!

While `.version` is a core part of Nixpkgs, I'm not very worried for breakage with the symlink. The worst that can happen is probably `[[ -f .version ]]` failing because it's not a regular file anymore.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
