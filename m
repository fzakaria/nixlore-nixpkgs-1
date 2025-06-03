From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: avoid transitive gtk dependency
Date: Tue, 03 Jun 2025 16:31:42 +0000
Message-ID: <413222.r2893286398@nixpkgs.nixlore.dev>
In-Reply-To: <413222@nixpkgs.nixlore.dev>
References: <413222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413222#pullrequestreview-2893286398
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff lgtm, I also couldn't find any usage of the ibus lib beyond the headers constants. Tests for `ibusMinimal` and `sdl3` run successfully on `aarch64-linux`.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
