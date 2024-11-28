From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_digikam:_8.4.0_=E2=86=92_8.5.0?=
Date: Thu, 28 Nov 2024 02:01:11 +0000
Message-ID: <358934.c2505118658@nixpkgs.nixlore.dev>
In-Reply-To: <358934@nixpkgs.nixlore.dev>
References: <358934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358934#issuecomment-2505118658
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is precisely that people will step up to take care of packages that matter to them, so that `meta.maintainers` stops being a useless field and we don’t have to keep around packages cared for and perhaps used by nobody, which impose a burden on other contributors as they take up resources during `staging` and ZHF, despite that effort potentially ultimately not benefiting anyone. Packages that nobody cares enough to be listed as a maintainer for, and that nothing else in the tree uses, will be dropped, yes; I think that’s how it should be. In this case, people clearly use and care about the package, so hopefully someone will list themselves before that happens – there will be plenty of warning.
