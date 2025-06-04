From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 14:22:17 +0000
Message-ID: <413682.c2940238127@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940238127
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is: `libspng` is unmaintained and currently broken on `staging-next`. There is https://github.com/NixOS/nixpkgs/pull/413837 a PR to disable the broken tests, but as time passes by aging and unmaintained softwares become incompatible with other libraries and dependencies.

Upstream issue about this: https://github.com/randy408/libspng/issues/276 which hasn't been addressed for two months.

We will likely fix spng build on Nixpkgs by disabling the tests, but more issues may pop up in the future causing it's removal.
