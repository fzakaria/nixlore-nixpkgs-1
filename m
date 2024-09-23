From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Mon, 23 Sep 2024 20:23:52 +0000
Message-ID: <344015.c2369304735@nixpkgs.nixlore.dev>
In-Reply-To: <344015@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#issuecomment-2369304735
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron I got the `updateScript` with `gitUpdater` working but fails to patch automatically (as it's using the `toLower` function) and making the version static with lowercase makes the patch work but revs are case-sensitive.

Is it ok to break convention here or how should I proceed?
