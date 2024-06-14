From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gradle:_8.7_=E2=86=92_8.8?=
Date: Fri, 14 Jun 2024 05:05:56 +0000
Message-ID: <316849.c2167218819@nixpkgs.nixlore.dev>
In-Reply-To: <316849@nixpkgs.nixlore.dev>
References: <316849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316849#issuecomment-2167218819
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz sure, but how long will it take until there is a new release of Mindustry that depends on a patched version of Arc and you found time to bump `pkgs.mindustry`? Months? I'd rather ask for you to pin `gradle = pkgs.gradle_7` in `pkgs.mindustry` in the meantime, which I expect to be a simple change. Thanks!
