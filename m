From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n.inputMethod: fix strictDeps build
Date: Mon, 26 Jan 2026 01:32:45 +0000
Message-ID: <394617.c3797566580@nixpkgs.nixlore.dev>
In-Reply-To: <394617@nixpkgs.nixlore.dev>
References: <394617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394617#issuecomment-3797566580
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst `strictDeps` build looks to be fixed on master, via https://github.com/NixOS/nixpkgs/pull/435014.

it doesn't actually set `strictDeps = true` to guard against future regressions though, so happy to merge that part of this PR if you rebase it. or probably OK to close this if you're not interested.
