From: "brahyerr" <brahyerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacsPackage.el-easydraw:_1.1.0_=E2=86=92_20240?= =?utf-8?q?529.1009?=
Date: Sun, 02 Jun 2024 17:56:20 +0000
Message-ID: <316625.c2143969330@nixpkgs.nixlore.dev>
In-Reply-To: <316625@nixpkgs.nixlore.dev>
References: <316625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316625#issuecomment-2143969330
X-GitHub-Login: brahyerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [Changes from previous tag to current tag](https://github.com/misohena/el-easydraw/compare/v1.1.0...v1.2.0)
> 
> Breaking changes are not allowed to be backported to the stable release. Does this update contains breaking changes? Some commits seem breaking to me. I do not use this package so take my words with a grain of salt.

After reviewing the commits again, I did find two breaking changes: one default keybinding is changed, and SVGs not generated using edraw cannot be opened in edraw (though it was buggy and never supported anyways). I'll be more careful next time regarding backports.
