From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: 3.4.37.2 -> 3.4.37.3
Date: Sun, 08 Sep 2024 11:59:40 +0000
Message-ID: <340481.c2336658261@nixpkgs.nixlore.dev>
In-Reply-To: <340481@nixpkgs.nixlore.dev>
References: <340481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340481#issuecomment-2336658261
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I should probably add something to [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) for running `pname.mitmCache.updateScript` automatically.

Or maybe it was done in this case? I ran it locally and there weren't any updates (as evident by the release notes).
