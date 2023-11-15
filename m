From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Wed, 15 Nov 2023 23:07:58 +0000
Message-ID: <267542.c1813413552@nixpkgs.nixlore.dev>
In-Reply-To: <267542@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#issuecomment-1813413552
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All changes you have made to init the package should be squashed, so when all looks correct you have 2 commits.
```
maintainers: add <handle>
<package>: init at x.x.x
```
and then the pr title should be `package: init at x.x.x`
