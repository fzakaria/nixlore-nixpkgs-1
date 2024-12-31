From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-24.11] envision: autopatchelf after build
Date: Tue, 31 Dec 2024 14:27:29 +0000
Message-ID: <365640.c2566494981@nixpkgs.nixlore.dev>
In-Reply-To: <365640@nixpkgs.nixlore.dev>
References: <365640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365640#issuecomment-2566494981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why the cherry-pick action is failing; I did have to manually resolve a merge conflict (maybe that's the issue?).

That action shows diffs to the supposedly cherry-picked commit and is there to prevent code injection in a backport.
