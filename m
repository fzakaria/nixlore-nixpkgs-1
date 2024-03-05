From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Tue, 05 Mar 2024 19:47:35 +0000
Message-ID: <285828.c1979514423@nixpkgs.nixlore.dev>
In-Reply-To: <285828@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#issuecomment-1979514423
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285828-to-release-23.11 origin/release-23.11
cd .worktree/backport-285828-to-release-23.11
git switch --create backport-285828-to-release-23.11
git cherry-pick -x f43fb4c110836bcbbbb5e6265f0d05293b819d7d f4c31eb9c516d2df638fe82ffac2b2dffac2e00c 5949927f4d48b1fd6c27340029a50b861c99624c 8d0197fe1e40da9365a3e2af51309feb52de0f6f 7491aa43a777881766e02f32c0e42b263d0a2469 d653d7800fef3b6b43aa695bdb7382eebb9990d2 b7f3d0df8fb5cc7994aa04ca7552dff6dcd98cf1 dae4e32f4b046943e3913f9dde7bebbcc2b1821b 68866194354da5cc7cf69914049c30b57c93f02b ee4ecc331b0b691500ec293959a88da9d5e2873a 42be235ec004c9fe3579ca9ef3ea29f47e92f673 b453c845f6fbf9053a046d44406d987bc1613c7e 7e3f284f13d90495963017c4b9d333b7440256c1 6addd0822026c2d1f406d8c9b5d0398c6ec382d9 ddb92f079f20a7d67c018ae3dd0a38fd1318753f
```
