From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: 2.18 -> unstable-2023-09-12, clean up
Date: Fri, 19 Jan 2024 15:30:48 +0000
Message-ID: <281288.c1900633095@nixpkgs.nixlore.dev>
In-Reply-To: <281288@nixpkgs.nixlore.dev>
References: <281288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281288#issuecomment-1900633095
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this package hasn't had a release in over 3 years now -- would you mind updating it to the latest commit (and change its version to `unstable-`)? It appears the compilation issue has been fixed upstream, as mentioned in this comment on a similar PR (https://github.com/NixOS/nixpkgs/pull/280925#issuecomment-1890951979), so we shouldn't need to set `CXXFLAGS` anymore after that.
